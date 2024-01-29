From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nheko segfaults on logout
Date: Mon, 29 Jan 2024 14:15:55 +0000
Message-ID: <284779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284779
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Login (no need to verify session)
2. Logout
3. Crashes with segfault after logout when trying to switch back to login

### Expected behavior
A clear and concise description of what you expected to happen.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
```
Error: signal 11:
nheko[0x9377c7]
/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libc.so.6(+0x3deb0)[0x7f083fe54eb0]
/nix/store/3sf9jhn4br2giddq8366rx3iczl3s995-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platformthemes/libqgtk3.so(+0x18e8a)[0x7f082e338e8a]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x23748)[0x7f081f551748]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x24165)[0x7f081f552165]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x25ce9)[0x7f081f553ce9]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x25ee7)[0x7f081f553ee7]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x16f4b)[0x7f081f544f4b]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x170a3)[0x7f081f5450a3]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x170a3)[0x7f081f5450a3]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/g5yywqd1dw6z114kgd93qcw3gn4g38di-qtdeclarative-5.15.12/lib/libQt5Quick.so.5(+0x3e3135)[0x7f08425e3135]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/QtQuick/Templates.2/libqtquicktemplates2plugin.so(+0x5c775)[0x7f081ebdb775]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/g5yywqd1dw6z114kgd93qcw3gn4g38di-qtdeclarative-5.15.12/lib/libQt5Quick.so.5(+0x3e2b45)[0x7f08425e2b45]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/QtQuick/Templates.2/libqtquicktemplates2plugin.so(+0x5caf5)[0x7f081ebdbaf5]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/nzkswdwizy03q3nh1gsij7gxjif9zfl6-qtdeclarative-5.15.12-bin/lib/qt-5.15.12/qml/QtQuick/Layouts/libqquicklayoutsplugin.so(+0x1a390)[0x7f081f45f390]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/g5yywqd1dw6z114kgd93qcw3gn4g38di-qtdeclarative-5.15.12/lib/libQt5Quick.so.5(+0x3e3bed)[0x7f08425e3bed]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObject5eventEP6QEvent+0x57)[0x7f0840707ce7]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Widgets.so.5(_ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent+0x7e)[0x7f0841570dce]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent+0x118)[0x7f08406dbc58]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData+0x1a1)[0x7f08406df2f1]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(+0x3359d3)[0x7f08407359d3]
/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/libglib-2.0.so.0(+0x5a744)[0x7f0841312744]
/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/libglib-2.0.so.0(+0x5d797)[0x7f0841315797]
/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2c)[0x7f0841315d8c]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE+0x66)[0x7f08407351b6]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE+0x13b)[0x7f08406da67b]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Widgets.so.5(_ZN7QDialog4execEv+0x1e7)[0x7f0841779ef7]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Widgets.so.5(+0x3b3fee)[0x7f08417b3fee]
nheko[0x865d39]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObject5eventEP6QEvent+0x290)[0x7f0840707f20]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Widgets.so.5(_ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent+0x7e)[0x7f0841570dce]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent+0x118)[0x7f08406dbc58]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData+0x1a1)[0x7f08406df2f1]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(+0x3359d3)[0x7f08407359d3]
Error: signal 6:
nheko[0x9377c7]
/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libc.so.6(+0x3deb0)[0x7f083fe54eb0]
/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libc.so.6(+0x8d02c)[0x7f083fea402c]
/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libc.so.6(raise+0x16)[0x7f083fe54e06]
nheko[0x93786b]
/nix/store/7jiqcrg061xi5clniy7z5pvkc4jiaqav-glibc-2.38-27/lib/libc.so.6(+0x3deb0)[0x7f083fe54eb0]
/nix/store/3sf9jhn4br2giddq8366rx3iczl3s995-qtbase-5.15.12-bin/lib/qt-5.15.12/plugins/platformthemes/libqgtk3.so(+0x18e8a)[0x7f082e338e8a]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x23748)[0x7f081f551748]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x24165)[0x7f081f552165]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x25ce9)[0x7f081f553ce9]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x25ee7)[0x7f081f553ee7]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x16f4b)[0x7f081f544f4b]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x170a3)[0x7f081f5450a3]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/Qt/labs/platform/libqtlabsplatformplugin.so(+0x170a3)[0x7f081f5450a3]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/g5yywqd1dw6z114kgd93qcw3gn4g38di-qtdeclarative-5.15.12/lib/libQt5Quick.so.5(+0x3e3135)[0x7f08425e3135]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/QtQuick/Templates.2/libqtquicktemplates2plugin.so(+0x5c775)[0x7f081ebdb775]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/g5yywqd1dw6z114kgd93qcw3gn4g38di-qtdeclarative-5.15.12/lib/libQt5Quick.so.5(+0x3e2b45)[0x7f08425e2b45]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/rk0903b4k7d280659fayg70rdhk9ls1d-qtquickcontrols2-5.15.12-bin/lib/qt-5.15.12/qml/QtQuick/Templates.2/libqtquicktemplates2plugin.so(+0x5caf5)[0x7f081ebdbaf5]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/nzkswdwizy03q3nh1gsij7gxjif9zfl6-qtdeclarative-5.15.12-bin/lib/qt-5.15.12/qml/QtQuick/Layouts/libqquicklayoutsplugin.so(+0x1a390)[0x7f081f45f390]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN14QObjectPrivate14deleteChildrenEv+0x6e)[0x7f0840705abe]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObjectD2Ev+0x414)[0x7f0840711f74]
/nix/store/g5yywqd1dw6z114kgd93qcw3gn4g38di-qtdeclarative-5.15.12/lib/libQt5Quick.so.5(+0x3e3bed)[0x7f08425e3bed]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObject5eventEP6QEvent+0x57)[0x7f0840707ce7]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Widgets.so.5(_ZN19QApplicationPrivate13notify_helperEP7QObjectP6QEvent+0x7e)[0x7f0841570dce]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN16QCoreApplication15notifyInternal2EP7QObjectP6QEvent+0x118)[0x7f08406dbc58]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN23QCoreApplicationPrivate16sendPostedEventsEP7QObjectiP11QThreadData+0x1a1)[0x7f08406df2f1]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(+0x3359d3)[0x7f08407359d3]
/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/libglib-2.0.so.0(+0x5a744)[0x7f0841312744]
/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/libglib-2.0.so.0(+0x5d797)[0x7f0841315797]
/nix/store/nynq8wryq2lzq92mcj0niiwady33qhss-glib-2.78.3/lib/libglib-2.0.so.0(g_main_context_iteration+0x2c)[0x7f0841315d8c]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN20QEventDispatcherGlib13processEventsE6QFlagsIN10QEventLoop17ProcessEventsFlagEE+0x66)[0x7f08407351b6]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN10QEventLoop4execE6QFlagsINS_17ProcessEventsFlagEE+0x13b)[0x7f08406da67b]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Widgets.so.5(_ZN7QDialog4execEv+0x1e7)[0x7f0841779ef7]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Widgets.so.5(+0x3b3fee)[0x7f08417b3fee]
nheko[0x865d39]
/nix/store/y88jh47z8whm3x075ahjklv1m3i2lg21-qtbase-5.15.12/lib/libQt5Core.so.5(_ZN7QObject5eventEP6QEvent+0x290)[0x7f0840707f20]
```
### Notify maintainers
@ekleog @fpletz

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.1, NixOS, 24.05 (Uakari), 24.05.20240125.ae5c332`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/9s5qs4hni9fj88x79iw6im7amv7ghb76-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/284779
