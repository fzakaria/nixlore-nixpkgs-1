From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] higan: 115-unstable-2023-11-13 -> 115-unstable-2024-02-17
Date: Thu, 22 Feb 2024 19:36:42 +0000
Message-ID: <290063.rc1499824771@nixpkgs.nixlore.dev>
In-Reply-To: <290063.patch.d5c43829dd32@nixpkgs.nixlore.dev>
References: <290063@nixpkgs.nixlore.dev> <290063.patch.d5c43829dd32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290063#discussion_r1499824771
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/bsnes/higan/default.nix b/pkgs/applications/emulators/bsnes/higan/default.nix
> @@ -152,7 +171,6 @@ stdenv.mkDerivation rec {
>      license = licenses.gpl3Plus;
>      maintainers = with maintainers; [ AndersonTorres ];
>      platforms = platforms.unix;
> -    broken = stdenv.isDarwin;

Still doesn't work

```
In file included from ../hiro/core/core.cpp:40:
../hiro/core/font.cpp:71:17: error: no matching member function for call to 'size'
  return pFont::size(*this, text);
         ~~~~~~~^~~~
../hiro/core/font.cpp:70:12: note: candidate function not viable: requires single argument 'text', but 2 arguments were provided
auto Font::size(const string& text) const -> Size {
           ^
../hiro/core/font.cpp:66:12: note: candidate function not viable: requires 0 arguments, but 2 were provided
auto Font::size() const -> float {
           ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:14:10: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
  return pApplication::exit();
         ^~~~~~~~~~~~
         Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:26:10: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
  return pApplication::modal();
         ^~~~~~~~~~~~
         Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:38:10: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
  return pApplication::run();
         ^~~~~~~~~~~~
         Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:42:10: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
  return pApplication::pendingEvents();
         ^~~~~~~~~~~~
         Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:46:10: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
  return pApplication::processEvents();
         ^~~~~~~~~~~~
         Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:51:10: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
  return pApplication::quit();
         ^~~~~~~~~~~~
         Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:80:27: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
  if(state().initialized) pApplication::setScreenSaver(screenSaver);
                          ^~~~~~~~~~~~
                          Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:142:5: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
    pApplication::initialize();
    ^~~~~~~~~~~~
    Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:43:
../hiro/core/application.cpp:143:5: error: use of undeclared identifier 'pApplication'; did you mean 'Application'?
    pApplication::setScreenSaver(state().screenSaver);
    ^~~~~~~~~~~~
    Application
../hiro/core/application.hpp:2:8: note: 'Application' declared here
struct Application {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:44:
../hiro/core/desktop.cpp:4:10: error: use of undeclared identifier 'pDesktop'; did you mean 'Desktop'?
  return pDesktop::size();
         ^~~~~~~~
         Desktop
../hiro/core/desktop.hpp:2:8: note: 'Desktop' declared here
struct Desktop {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:44:
../hiro/core/desktop.cpp:8:10: error: use of undeclared identifier 'pDesktop'; did you mean 'Desktop'?
  return pDesktop::workspace();
         ^~~~~~~~
         Desktop
../hiro/core/desktop.hpp:2:8: note: 'Desktop' declared here
struct Desktop {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:45:
../hiro/core/monitor.cpp:4:10: error: use of undeclared identifier 'pMonitor'; did you mean 'Monitor'?
  return pMonitor::count();
         ^~~~~~~~
         Monitor
../hiro/core/monitor.hpp:2:8: note: 'Monitor' declared here
struct Monitor {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:45:
../hiro/core/monitor.cpp:8:10: error: use of undeclared identifier 'pMonitor'; did you mean 'Monitor'?
  return pMonitor::dpi(monitor ? monitor() : primary());
         ^~~~~~~~
         Monitor
../hiro/core/monitor.hpp:2:8: note: 'Monitor' declared here
struct Monitor {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:45:
../hiro/core/monitor.cpp:12:10: error: use of undeclared identifier 'pMonitor'; did you mean 'Monitor'?
  return pMonitor::geometry(monitor ? monitor() : primary());
         ^~~~~~~~
         Monitor
../hiro/core/monitor.hpp:2:8: note: 'Monitor' declared here
struct Monitor {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:45:
../hiro/core/monitor.cpp:16:10: error: use of undeclared identifier 'pMonitor'; did you mean 'Monitor'?
  return pMonitor::primary();
         ^~~~~~~~
         Monitor
../hiro/core/monitor.hpp:2:8: note: 'Monitor' declared here
struct Monitor {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:45:
../hiro/core/monitor.cpp:20:10: error: use of undeclared identifier 'pMonitor'; did you mean 'Monitor'?
  return pMonitor::workspace(monitor ? monitor() : primary());
         ^~~~~~~~
         Monitor
../hiro/core/monitor.hpp:2:8: note: 'Monitor' declared here
struct Monitor {
       ^
In file included from ../hiro/hiro.cpp:5:
In file included from ../hiro/core/core.cpp:46:
../hiro/core/keyboard.cpp:46:18: error: use of undeclared identifier 'pKeyboard'; did you mean 'Keyboard'?
  auto pressed = pKeyboard::poll();
                 ^~~~~~~~~
                 Keyboard
../hiro/core/core.hpp:330:8: note: 'Keyboard' declared here
struct Keyboard {
       ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
10 warnings and 20 errors generated.
make: *** [../hiro/GNUmakefile:73: obj/hiro-gtk3.o] Error 1
make: Leaving directory '/private/tmp/nix-build-higan-115-unstable-2024-02-17.drv-0/source/higan-ui'
error: builder for '/nix/store/fkkb95bkmy8p423zp0d4fgj1lgs0d00j-higan-115-unstable-2024-02-17.drv' failed with exit code 2;
```
