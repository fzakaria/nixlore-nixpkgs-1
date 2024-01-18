From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wolfram-notebook: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Date: Thu, 18 Jan 2024 05:23:02 +0000
Message-ID: <279311.c1897821124@nixpkgs.nixlore.dev>
In-Reply-To: <279311@nixpkgs.nixlore.dev>
References: <279311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279311#issuecomment-1897821124
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Logs
```
Jan 17 20:10:23 ulysses-legion-r7000 wolfram-notebook-start[285887]: [W 2024-01-17 20:10:23.828 ServerApp] A `_jupyter_server_extension_points` function was not found in jupyter_lsp. Instead, a `_jupyter_server_extension_paths` function was found and will be used for now. This function name will be deprecated in future releases of Jupyter Server.
Jan 17 20:10:23 ulysses-legion-r7000 wolfram-notebook-start[285887]: [W 2024-01-17 20:10:23.886 ServerApp] A `_jupyter_server_extension_points` function was not found in notebook_shim. Instead, a `_jupyter_server_extension_paths` function was found and will be used for now. This function name will be deprecated in future releases of Jupyter Server.
Jan 17 20:10:23 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:23.887 ServerApp] jupyter_lsp | extension was successfully linked.
Jan 17 20:10:23 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:23.891 ServerApp] jupyter_server_terminals | extension was successfully linked.
Jan 17 20:10:23 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:23.895 ServerApp] jupyterlab | extension was successfully linked.
Jan 17 20:10:23 ulysses-legion-r7000 wolfram-notebook-start[285887]: [W 2024-01-17 20:10:23.897 JupyterNotebookApp] 'port' has moved from NotebookApp to ServerApp. This config will be passed to ServerApp. Be sure to update your config before our next release.
Jan 17 20:10:23 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:23.900 ServerApp] notebook | extension was successfully linked.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.173 ServerApp] notebook_shim | extension was successfully linked.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [W 2024-01-17 20:10:24.190 ServerApp] All authentication is disabled.  Anyone who can connect to this server will be able to run code.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.191 ServerApp] notebook_shim | extension was successfully loaded.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.193 ServerApp] jupyter_lsp | extension was successfully loaded.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.194 ServerApp] jupyter_server_terminals | extension was successfully loaded.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.196 LabApp] JupyterLab extension loaded from /nix/store/zc8r229gdgb5i3k2yvqbkd9vnwyz6ccw-python3-3.11.6-env/lib/python3.11/site-packages/jupyterlab
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.196 LabApp] JupyterLab application directory is /nix/store/zc8r229gdgb5i3k2yvqbkd9vnwyz6ccw-python3-3.11.6-env/share/jupyter/lab
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.197 LabApp] Extension Manager is 'pypi'.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.198 ServerApp] jupyterlab | extension was successfully loaded.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.233 ServerApp] notebook | extension was successfully loaded.
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.234 ServerApp] Serving notebooks from local directory: /home/ulysses/data/jupyter
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.234 ServerApp] Jupyter Server 2.12.1 is running at:
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.234 ServerApp] http://localhost:8889/tree
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.234 ServerApp]     http://127.0.0.1:8889/tree
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.234 ServerApp] Use Control-C to stop this server and shut down all kernels (twice to skip confirmation).
Jan 17 20:10:24 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:24.250 ServerApp] Skipped non-installed server(s): bash-language-server, dockerfile-language-server-nodejs, javascript-typescript-langserver, jedi-language-server, julia-language-server, pyright, python-language-server, python-lsp-server, r-languageserver, sql-language-server, texlab, typescript-language-server, unified-language-server, vscode-css-languageserver-bin, vscode-html-languageserver-bin, vscode-json-languageserver-bin, yaml-language-server
Jan 17 20:10:32 ulysses-legion-r7000 wolfram-notebook-start[285887]: [I 2024-01-17 20:10:32.752 ServerApp] Kernel started: b98b8ea9-d55c-4009-aa2f-ff6c33b2caf1
Jan 17 20:10:34 ulysses-legion-r7000 wolfram-notebook-start[285935]: Qt issued a fatal error: Cannot find libdbus-1 in your system to resolve symbol 'dbus_get_local_machine_id'.
Jan 17 20:10:34 ulysses-legion-r7000 wolfram-notebook-start[285935]: Qt tried to load plugins from:
Jan 17 20:10:34 ulysses-legion-r7000 wolfram-notebook-start[285935]: /nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine/SystemFiles/Libraries/Linux-x86-64/Qt/plugins
Jan 17 20:10:34 ulysses-legion-r7000 wolfram-notebook-start[285935]: /nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine/SystemFiles/FrontEnd/Binaries/Linux-x86-64
Jan 17 20:10:34 ulysses-legion-r7000 wolfram-notebook-start[285935]: Mathematica was installed in /nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine
Jan 17 20:10:34 ulysses-legion-r7000 systemd-coredump[285946]: Process 285935 (.WolframPlayer-) of user 1000 dumped core.
                                                               
                                                               Module libxcb-util.so.1 without build-id.
                                                               Module libICE.so.6 without build-id.
                                                               Module libSM.so.6 without build-id.
                                                               Module libX11-xcb.so.1 without build-id.
                                                               Module libxcb-xkb.so.1 without build-id.
                                                               Module libxcb-shape.so.0 without build-id.
                                                               Module libxcb-render.so.0 without build-id.
                                                               Module libxcb-xfixes.so.0 without build-id.
                                                               Module libxcb-sync.so.1 without build-id.
                                                               Module libxcb-shm.so.0 without build-id.
                                                               Module libxcb-randr.so.0 without build-id.
                                                               Module libxcb-keysyms.so.1 without build-id.
                                                               Module libxcb-image.so.0 without build-id.
                                                               Module libxkbcommon-x11.so.0 without build-id.
                                                               Module libXdmcp.so.6 without build-id.
                                                               Module libXau.so.6 without build-id.
                                                               Module libxcb.so.1 without build-id.
                                                               Module libbrotlicommon.so.1 without build-id.
                                                               Module libEGL.so.1 without build-id.
                                                               Module libxkbcommon.so.0 without build-id.
                                                               Module libexpat.so.1 without build-id.
                                                               Module libasound.so.2 without build-id.
                                                               Module libGLdispatch.so.0 without build-id.
                                                               Module libXext.so.6 without build-id.
                                                               Module libX11.so.6 without build-id.
                                                               Module libGLX.so.0 without build-id.
                                                               Module libbrotlidec.so.1 without build-id.
                                                               Module libpng16.so.16 without build-id.
                                                               Module libbz2.so.1 without build-id.
                                                               Module libgcc_s.so.1 without build-id.
                                                               Module libstdc++.so.6 without build-id.
                                                               Module libfontconfig.so.1 without build-id.
                                                               Module libz.so.1 without build-id.
                                                               Module libportaudio.so.2 without build-id.
                                                               Module libGL.so.1 without build-id.
                                                               Module libfreetype.so.6 without build-id.
                                                               Stack trace of thread 285935:
                                                               #0  0x00007f2c312a4d7c __pthread_kill_implementation (libc.so.6 + 0x8cd7c)
                                                               #1  0x00007f2c312559c6 raise (libc.so.6 + 0x3d9c6)
                                                               #2  0x00007f2c3123e984 abort (libc.so.6 + 0x26984)
                                                               #3  0x00007f2c318a98ec _ZNK14QMessageLogger5fatalEPKcz (libQt6Core.so.6 + 0xa98ec)
                                                               #4  0x00007f2c3374895a _Z16qdbus_resolve_mePKc.cold (libQt6DBus.so.6 + 0x2395a)
                                                               #5  0x00007f2c3375dccc _ZN15QDBusConnection14localMachineIdEv (libQt6DBus.so.6 + 0x38ccc)
                                                               #6  0x00007f2c2e8eb2b3 _ZN32QIBusPlatformInputContextPrivate13getSocketPathEv (libibusplatforminputcontextplugin.so + 0x142b3)
                                                               #7  0x00007f2c2e8efb4a _ZN25QIBusPlatformInputContextC2Ev (libibusplatforminputcontextplugin.so + 0x18b4a)
                                                               #8  0x00007f2c2e8e9bf2 _ZN31QIbusPlatformInputContextPlugin6createERK7QStringRK5QListIS0_E (libibusplatforminputcontextplugin.so + 0x12bf2)
                                                               #9  0x00007f2c321e7667 _ZN28QPlatformInputContextFactory6createERK7QString (libQt6Gui.so.6 + 0x1e7667)
                                                               #10 0x00007f2c2ed49096 _ZN15QXcbIntegration10initializeEv (libQt6XcbQpa.so.6 + 0x54096)
                                                               #11 0x00007f2c31965d86 _ZN23QCoreApplicationPrivate4initEv (libQt6Core.so.6 + 0x165d86)
                                                               #12 0x00007f2c321c1660 _ZN22QGuiApplicationPrivate4initEv (libQt6Gui.so.6 + 0x1c1660)
                                                               #13 0x00007f2c32b7c359 _ZN19QApplicationPrivate4initEv (libQt6Widgets.so.6 + 0x17c359)
                                                               #14 0x0000000000e303a2 n/a (.WolframPlayer-wrapped + 0xa313a2)
                                                               #15 0x00000000005c537f n/a (.WolframPlayer-wrapped + 0x1c637f)
                                                               #16 0x00007f2c3123ffce __libc_start_call_main (libc.so.6 + 0x27fce)
                                                               #17 0x00007f2c31240089 __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x28089)
                                                               #18 0x00000000005c4155 n/a (.WolframPlayer-wrapped + 0x1c5155)
                                                               
                                                               Stack trace of thread 285939:
                                                               #0  0x00007f2c3129fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                               #1  0x00007f2c312a276c pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8a76c)
                                                               #2  0x00007f2c3936820a _ZN8MathLink18MLPthreadCondition4WaitEl (libML64i4.so + 0x16820a)
                                                               #3  0x00007f2c392bf8b7 _ZN8MathLink19MLSharedMemoryWorld7Thread1Ev (libML64i4.so + 0xbf8b7)
                                                               #4  0x00007f2c39382a40 execute_native_thread_routine (libML64i4.so + 0x182a40)
                                                               #5  0x00007f2c312a3084 start_thread (libc.so.6 + 0x8b084)
                                                               #6  0x00007f2c3132560c __clone3 (libc.so.6 + 0x10d60c)
                                                               
                                                               Stack trace of thread 285937:
                                                               #0  0x00007f2c3129fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                               #1  0x00007f2c312a276c pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8a76c)
                                                               #2  0x00007f2c3936a2da _ZN8MathLink32recordManagerWatchThreadFunctionEPv (libML64i4.so + 0x16a2da)
                                                               #3  0x00007f2c39382a40 execute_native_thread_routine (libML64i4.so + 0x182a40)
                                                               #4  0x00007f2c312a3084 start_thread (libc.so.6 + 0x8b084)
                                                               #5  0x00007f2c3132560c __clone3 (libc.so.6 + 0x10d60c)
                                                               
                                                               Stack trace of thread 285944:
                                                               #0  0x00007f2c31317d8f __poll (libc.so.6 + 0xffd8f)
                                                               #1  0x00007f2c31683d52 _xcb_conn_wait (libxcb.so.1 + 0xdd52)
                                                               #2  0x00007f2c316860ba xcb_wait_for_event (libxcb.so.1 + 0x100ba)
                                                               #3  0x00007f2c2ed456a8 _ZN14QXcbEventQueue3runEv (libQt6XcbQpa.so.6 + 0x506a8)
                                                               #4  0x00007f2c31ae040f _ZN14QThreadPrivate5startEPv (libQt6Core.so.6 + 0x2e040f)
                                                               #5  0x00007f2c312a3084 start_thread (libc.so.6 + 0x8b084)
                                                               #6  0x00007f2c3132560c __clone3 (libc.so.6 + 0x10d60c)
                                                               
                                                               Stack trace of thread 285938:
                                                               #0  0x00007f2c3129fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                               #1  0x00007f2c312a2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                               #2  0x00007f2c39368257 _ZN8MathLink18MLPthreadCondition4WaitEl (libML64i4.so + 0x168257)
                                                               #3  0x00007f2c392d77f1 _ZN8MathLink12MLTCPIPWorld27SignalHandlerThreadFunctionEv (libML64i4.so + 0xd77f1)
                                                               #4  0x00007f2c39382a40 execute_native_thread_routine (libML64i4.so + 0x182a40)
                                                               #5  0x00007f2c312a3084 start_thread (libc.so.6 + 0x8b084)
                                                               #6  0x00007f2c3132560c __clone3 (libc.so.6 + 0x10d60c)
                                                               
                                                               Stack trace of thread 285940:
                                                               #0  0x00007f2c3129fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                               #1  0x00007f2c312a2488 pthread_cond_wait@@GLIBC_2.3.2 (libc.so.6 + 0x8a488)
                                                               #2  0x00007f2c39368257 _ZN8MathLink18MLPthreadCondition4WaitEl (libML64i4.so + 0x168257)
                                                               #3  0x00007f2c3937f0b4 _ZN8MathLink26syncObjectBackgroundThreadEPv (libML64i4.so + 0x17f0b4)
                                                               #4  0x00007f2c39382a40 execute_native_thread_routine (libML64i4.so + 0x182a40)
                                                               #5  0x00007f2c312a3084 start_thread (libc.so.6 + 0x8b084)
                                                               #6  0x00007f2c3132560c __clone3 (libc.so.6 + 0x10d60c)
                                                               
                                                               Stack trace of thread 285941:
                                                               #0  0x00007f2c3129fc96 __futex_abstimed_wait_common (libc.so.6 + 0x87c96)
                                                               #1  0x00007f2c312a276c pthread_cond_timedwait@@GLIBC_2.3.2 (libc.so.6 + 0x8a76c)
                                                               #2  0x00007f2c3936820a _ZN8MathLink18MLPthreadCondition4WaitEl (libML64i4.so + 0x16820a)
                                                               #3  0x00007f2c392c4506 _ZN8MathLink19MLSharedMemoryWorld31OtherProcessWatchThreadFunctionEv (libML64i4.so + 0xc4506)
                                                               #4  0x00007f2c39382a40 execute_native_thread_routine (libML64i4.so + 0x182a40)
                                                               #5  0x00007f2c312a3084 start_thread (libc.so.6 + 0x8b084)
                                                               #6  0x00007f2c3132560c __clone3 (libc.so.6 + 0x10d60c)
                                                               ELF object binary architecture: AMD x86-64
░░ Subject: Process 285935 (.WolframPlayer-) dumped core
░░ Defined-By: systemd
░░ Support: https://lists.freedesktop.org/mailman/listinfo/systemd-devel
░░ Documentation: man:core(5)
░░ 
░░ Process 285935 (.WolframPlayer-) crashed and dumped core.
░░ 
░░ This usually indicates a programming error in the crashing program and
░░ should be reported to its vendor as a bug.
Jan 17 20:10:34 ulysses-legion-r7000 wolfram-notebook-start[285928]: /nix/store/ny1n0rr33hxash4p594sz2z1yfmv7r94-wolfram-engine-13.3.0/libexec/WolframEngine/Executables/WolframPlayer: line 154: 285935 Aborted                 (core dumped) "${MathematicaFE}" ${MESA_FLAG} -topDirectory "${TopDirectory}" "$@"
```
The dumped core is here. Still cannot see what is the exact problem, though.
