From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scilab: 6.1.1 -> 2025.0.0
Date: Mon, 31 Mar 2025 07:50:03 +0000
Message-ID: <394823.c2765410406@nixpkgs.nixlore.dev>
In-Reply-To: <394823@nixpkgs.nixlore.dev>
References: <394823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394823#issuecomment-2765410406
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  ~/󰇘/nixpkgs  scilab
❯  nom build .#scilab-bin
Finished at 13:18:49 after 11s

  ~/󰇘/nixpkgs  scilab took 11s
❯  ./result/bin/scilab
Cannot find this look and feel:
[GTK look and feel - com.sun.java.swing.plaf.gtk.GTKLookAndFeel] not supported on this platform
terminate called after throwing an instance of 'GiwsException::JniCallMethodException'
  what():  Exception when calling Java method : java.lang.reflect.InvocationTargetException
 at java.desktop/sun.font.FontManagerFactory$1.run(Unknown Source)
 at java.base/java.security.AccessController.doPrivileged(Unknown Source)
 at java.desktop/sun.font.FontManagerFactory.getInstance(Unknown Source)
 at java.desktop/sun.font.SunFontManager.getInstance(Unknown Source)
 at java.desktop/sun.font.FontDesignMetrics.getMetrics(Unknown Source)
 at java.desktop/sun.swing.SwingUtilities2.getFontMetrics(Unknown Source)
 at java.desktop/javax.swing.JComponent.getFontMetrics(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicLabelUI.getPreferredSize(Unknown Source)
 at java.desktop/javax.swing.JComponent.getPreferredSize(Unknown Source)
 at java.desktop/javax.swing.tree.DefaultTreeCellRenderer.getPreferredSize(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicTreeUI$NodeDimensionsHandler.getNodeDimensions(Unknown Source)
 at java.desktop/javax.swing.tree.AbstractLayoutCache.getNodeDimensions(Unknown Source)
 at java.desktop/javax.swing.tree.VariableHeightLayoutCache$TreeStateNode.updatePreferredSize(Unknown Source)
 at java.desktop/javax.swing.tree.VariableHeightLayoutCache.rebuild(Unknown Source)
 at java.desktop/javax.swing.tree.VariableHeightLayoutCache.setModel(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicTreeUI.setModel(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicTreeUI$Handler.propertyChange(Unknown Source)
 at java.desktop/java.beans.PropertyChangeSupport.fire(Unknown Source)
 at java.desktop/java.beans.PropertyChangeSupport.firePropertyChange(Unknown Source)
 at java.desktop/java.beans.PropertyChangeSupport.firePropertyChange(Unknown Source)
 at java.desktop/java.awt.Component.firePropertyChange(Unknown Source)
 at java.desktop/javax.swing.JTree.setModel(Unknown Source)
 at java.desktop/javax.swing.JTree.<init>(Unknown Source)
 at org.scilab.modules.history_browser.CommandHistory$HistoryTree.<init>(Unknown Source)
 at org.scilab.modules.history_browser.CommandHistory.initialize(Unknown Source)
 at org.scilab.modules.history_manager.HistoryManagementJNI.setSearchedTokenInScilabHistory(Native Method)
 at org.scilab.modules.history_manager.HistoryManagement.setSearchedTokenInScilabHistory(Unknown Source)
 at org.scilab.modules.console.SciHistoryManager.<init>(Unknown Source)
 at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance0(Native Method)
 at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance(Unknown Source)
 at java.base/jdk.internal.reflect.DelegatingConstructorAccessorImpl.newInstance(Unknown Source)
 at java.base/java.lang.reflect.Constructor.newInstanceWithCaller(Unknown Source)
 at java.base/java.lang.reflect.ReflectAccess.newInstance(Unknown Source)
 at java.base/jdk.internal.reflect.ReflectionFactory.newInstance(Unknown Source)
 at java.base/java.lang.Class.newInstance(Unknown Source)
 at com.artenum.rosetta.util.ConfigurationBuilder$ConfigurationHandler.invoke(ConfigurationBuilder.java:211)
 at jdk.proxy2/jdk.proxy2.$Proxy2.getHistoryManager(Unknown Source)
 at org.scilab.modules.console.SciConsole.<init>(Unknown Source)
 at org.scilab.modules.gui.bridge.console.SwingScilabConsole.<init>(Unknown Source)
 at org.scilab.modules.gui.console.ScilabConsoleBridge.createConsole(Unknown Source)
 at org.scilab.modules.gui.bridge.ScilabBridge.createConsole(Unknown Source)
 at org.scilab.modules.gui.console.ScilabConsole.<init>(Unknown Source)
 at org.scilab.modules.gui.console.ScilabConsole.createConsole(Unknown Source)
 at org.scilab.modules.core.ConsoleTab.getConsoleTab(Unknown Source)
 at org.scilab.modules.core.ConsoleTabFactory.getTab(Unknown Source)
 at org.scilab.modules.gui.tabfactory.ScilabTabFactory.getTab(Unknown Source)
 at org.scilab.modules.gui.utils.WindowsConfigurationManager.createDescendantTabs(Unknown Source)
 at org.scilab.modules.gui.utils.WindowsConfigurationManager.startRestoration(Unknown Source)
 at org.scilab.modules.gui.utils.WindowsConfigurationManager.restoreUUID(Unknown Source)
 at org.scilab.modules.gui.SwingView.CreateObjectFromType(Unknown Source)
 at org.scilab.modules.gui.SwingView$1.run(Unknown Source)
 at java.desktop/java.awt.event.InvocationEvent.dispatch(Unknown Source)
 at java.desktop/java.awt.EventQueue.dispatchEventImpl(Unknown Source)
 at java.desktop/java.awt.EventQueue$4.run(Unknown Source)
 at java.desktop/java.awt.EventQueue$4.run(Unknown Source)
 at java.base/java.security.AccessController.doPrivileged(Unknown Source)
 at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(Unknown Source)
 at java.desktop/java.awt.EventQueue.dispatchEvent(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEvents(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEvents(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.run(Unknown Source)
java.lang.reflect.InvocationTargetException
 at java.desktop/sun.font.FontManagerFactory$1.run(Unknown Source)
 at java.base/java.security.AccessController.doPrivileged(Unknown Source)
 at java.desktop/sun.font.FontManagerFactory.getInstance(Unknown Source)
 at java.desktop/sun.font.SunFontManager.getInstance(Unknown Source)
 at java.desktop/sun.font.FontDesignMetrics.getMetrics(Unknown Source)
 at java.desktop/sun.swing.SwingUtilities2.getFontMetrics(Unknown Source)
 at java.desktop/javax.swing.JComponent.getFontMetrics(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicLabelUI.getPreferredSize(Unknown Source)
 at java.desktop/javax.swing.JComponent.getPreferredSize(Unknown Source)
 at java.desktop/javax.swing.tree.DefaultTreeCellRenderer.getPreferredSize(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicTreeUI$NodeDimensionsHandler.getNodeDimensions(Unknown Source)
 at java.desktop/javax.swing.tree.AbstractLayoutCache.getNodeDimensions(Unknown Source)
 at java.desktop/javax.swing.tree.VariableHeightLayoutCache$TreeStateNode.updatePreferredSize(Unknown Source)
 at java.desktop/javax.swing.tree.VariableHeightLayoutCache.rebuild(Unknown Source)
 at java.desktop/javax.swing.tree.VariableHeightLayoutCache.setModel(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicTreeUI.setModel(Unknown Source)
 at java.desktop/javax.swing.plaf.basic.BasicTreeUI$Handler.propertyChange(Unknown Source)
 at java.desktop/java.beans.PropertyChangeSupport.fire(Unknown Source)
 at java.desktop/java.beans.PropertyChangeSupport.firePropertyChange(Unknown Source)
 at java.desktop/java.beans.PropertyChangeSupport.firePropertyChange(Unknown Source)
 at java.desktop/java.awt.Component.firePropertyChange(Unknown Source)
 at java.desktop/javax.swing.JTree.setModel(Unknown Source)
 at java.desktop/javax.swing.JTree.<init>(Unknown Source)
 at org.scilab.modules.history_browser.CommandHistory$HistoryTree.<init>(Unknown Source)
 at org.scilab.modules.history_browser.CommandHistory.initialize(Unknown Source)
 at org.scilab.modules.history_manager.HistoryManagementJNI.setSearchedTokenInScilabHistory(Native Method)
 at org.scilab.modules.history_manager.HistoryManagement.setSearchedTokenInScilabHistory(Unknown Source)
 at org.scilab.modules.console.SciHistoryManager.<init>(Unknown Source)
 at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance0(Native Method)
 at java.base/jdk.internal.reflect.NativeConstructorAccessorImpl.newInstance(Unknown Source)
 at java.base/jdk.internal.reflect.DelegatingConstructorAccessorImpl.newInstance(Unknown Source)
 at java.base/java.lang.reflect.Constructor.newInstanceWithCaller(Unknown Source)
 at java.base/java.lang.reflect.ReflectAccess.newInstance(Unknown Source)
 at java.base/jdk.internal.reflect.ReflectionFactory.newInstance(Unknown Source)
 at java.base/java.lang.Class.newInstance(Unknown Source)
 at com.artenum.rosetta.util.ConfigurationBuilder$ConfigurationHandler.invoke(ConfigurationBuilder.java:211)
 at jdk.proxy2/jdk.proxy2.$Proxy2.getHistoryManager(Unknown Source)
 at org.scilab.modules.console.SciConsole.<init>(Unknown Source)
 at org.scilab.modules.gui.bridge.console.SwingScilabConsole.<init>(Unknown Source)
 at org.scilab.modules.gui.console.ScilabConsoleBridge.createConsole(Unknown Source)
 at org.scilab.modules.gui.bridge.ScilabBridge.createConsole(Unknown Source)
 at org.scilab.modules.gui.console.ScilabConsole.<init>(Unknown Source)
 at org.scilab.modules.gui.console.ScilabConsole.createConsole(Unknown Source)
 at org.scilab.modules.core.ConsoleTab.getConsoleTab(Unknown Source)
 at org.scilab.modules.core.ConsoleTabFactory.getTab(Unknown Source)
 at org.scilab.modules.gui.tabfactory.ScilabTabFactory.getTab(Unknown Source)
 at org.scilab.modules.gui.utils.WindowsConfigurationManager.createDescendantTabs(Unknown Source)
 at org.scilab.modules.gui.utils.WindowsConfigurationManager.startRestoration(Unknown Source)
 at org.scilab.modules.gui.utils.WindowsConfigurationManager.restoreUUID(Unknown Source)
 at org.scilab.modules.gui.SwingView.CreateObjectFromType(Unknown Source)
 at org.scilab.modules.gui.SwingView$1.run(Unknown Source)
 at java.desktop/java.awt.event.InvocationEvent.dispatch(Unknown Source)
 at java.desktop/java.awt.EventQueue.dispatchEventImpl(Unknown Source)
 at java.desktop/java.awt.EventQueue$4.run(Unknown Source)
 at java.desktop/java.awt.EventQueue$4.run(Unknown Source)
 at java.base/java.security.AccessController.doPrivileged(Unknown Source)
 at java.base/java.security.ProtectionDomain$JavaSecurityAccessImpl.doIntersectionPrivilege(Unknown Source)
 at java.desktop/java.awt.EventQueue.dispatchEvent(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpOneEventForFilters(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEventsForFilter(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEventsForHierarchy(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEvents(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.pumpEvents(Unknown Source)
 at java.desktop/java.awt.EventDispatchThread.run(Unknown Source)

A fatal error has been detected by Scilab.
Please check your user-defined functions (or external module ones) should they appear in the stack trace.
Otherwise you can report a bug on https://gitlab.com/scilab/scilab/-/issues with:
 * a sample code which reproduces the issue
 * the result of [a, b] = getdebuginfo()
 * the following information:
[Ainz-NIX:89210] Signal: Aborted (6)
[Ainz-NIX:89210] Signal code:  (-6)

Call stack:
   1: 0x9916c  < >                              (/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6)
   2: 0x40e86  <gsignal>                        (/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6)
   3: 0x2893a  <abort>                          (/nix/store/rmy663w9p7xb202rcln4jjzmvivznmz8-glibc-2.40-66/lib/libc.so.6)
   4: 0xa994a  < >                              (/home/masum/Dev-Environment/nixpkgs/result/lib/thirdparty/redist/libscistdc++.so.6)
   5: 0xb516a  < >                              (/home/masum/Dev-Environment/nixpkgs/result/lib/thirdparty/redist/libscistdc++.so.6)
   6: 0xb51d5  < >                              (/home/masum/Dev-Environment/nixpkgs/result/lib/thirdparty/redist/libscistdc++.so.6)
   7: 0xb5428  < >                              (/home/masum/Dev-Environment/nixpkgs/result/lib/thirdparty/redist/libscistdc++.so.6)
   8: 0x393f   < >                              (/home/masum/Dev-Environment/nixpkgs/result/lib/scilab/libscihistory_browser.so.2025)
   9: 0xdb59   <HistoryManager::HistoryManager()> (/home/masum/Dev-Environment/nixpkgs/result/lib/scilab/libscihistory_manager.so.2025)
  10: 0xe925   <HistoryManager::getInstance()>  (/home/masum/Dev-Environment/nixpkgs/result/lib/scilab/libscihistory_manager.so.2025)
  11: 0xed49   <setSearchedTokenInScilabHistory> (/home/masum/Dev-Environment/nixpkgs/result/lib/scilab/libscihistory_manager.so.2025)
  12: 0xb967   <Java_org_scilab_modules_history_1manager_HistoryManagementJNI_setSearchedTokenInScilabHistory> (/home/masum/Dev-Environment/nixpkgs/result/lib/scilab/libscihistory_manager.so.2025)
  13: ?        ?                                (?)
End of stack
```
Fails to launch, any idea what could be wrong?
