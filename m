From: "slavalamp" <slavalamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord-canary: error at startup
Date: Wed, 01 Nov 2023 21:26:37 +0000
Message-ID: <264888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264888
X-GitHub-Login: slavalamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
when i launch the app, an error message appears and nothing happens past that

### Steps To Reproduce
1. install discord-canary 0.0.171 (i'm not sure what was the last working version though)
2. launch the app
3. get the error

### Expected behavior
no error

### Screenshots
https://github.com/NixOS/nixpkgs/assets/53832230/56276736-6584-4822-ae68-b161077fdc53

### Additional context

im using nixos with home-manager and flakes if that's relevant

full log
```
[Nix] Disabling updates already done
DiscordCanary 0.0.171
Starting app.
Starting updater.
2023-11-01T21:01:52.949Z [Modules] Modules initializing
2023-11-01T21:01:52.949Z [Modules] Distribution: remote
2023-11-01T21:01:52.949Z [Modules] Host updates: disabled
2023-11-01T21:01:52.949Z [Modules] Module updates: enabled
2023-11-01T21:01:52.949Z [Modules] Module install path: /home/slava/.config/discordcanary/0.0.171/modules
2023-11-01T21:01:52.949Z [Modules] Module installed file path: /home/slava/.config/discordcanary/0.0.171/modules/installed.json
2023-11-01T21:01:52.949Z [Modules] Module download path: /home/slava/.config/discordcanary/0.0.171/modules/pending
splashScreen.initSplash(false)
blackbox: 2023-11-01T21:01:52.962Z 0 

----------------------------------------------
blackbox: 2023-11-01T21:01:52.973Z 1 Discord starting: {"releaseChannel":"canary","version":"0.0.171"}, modulepath: /home/slava/.config/discordcanary/0.0.171/modules
blackbox: 2023-11-01T21:01:52.985Z 2 ✅ webContents.created web1 ""
blackbox: 2023-11-01T21:01:52.987Z 3 ✅ window.created win1 "discord"
splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
2023-11-01T21:01:53.069Z [Modules] No updates to install
splashScreen: no-pending-updates
2023-11-01T21:01:53.069Z [Modules] Host is up to date.
2023-11-01T21:01:53.069Z [Modules] Checking for module updates at https://discord.com/api/modules/canary/versions.json
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
2023-11-01T21:01:53.075Z [Modules] No module updates available.
splashScreen: update-check-finished true 0 false
splashScreen.launchMainWindow: false
splashScreen.updateSplashState launching launching {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
blackbox: 2023-11-01T21:01:53.111Z 4 Sentry report: {"sdk":{"name":"sentry.javascript.electron","packages":[{"name":"npm:@sentry/electron","version":"4.13.0"}],"version":"4.13.0","integrations":["SentryMinidump","ElectronBreadcrumbs","Net","MainContext","ChildProcess","OnUncaughtException","PreloadInjection","AdditionalContext","Screenshots","InboundFilters","FunctionToString","Console","Http","Undici","OnUnhandledRejection","ContextLines","LocalVariables","Modules","RequestData","LinkedErrors"]},"contexts":{"trace":{"trace_id":"48f43fb24ded4896a36d0c04b09eeaa0","span_id":"81bea75ddbfbfab5"},"app":{"app_name":"discord","app_version":"0.0.171","app_start_time":"2023-11-01T21:01:52.659Z"},"os":{"kernel_version":"6.1.60","name":"Ubuntu Linux","version":"\"23.11\""},"browser":{"name":"Chrome"},"chrome":{"name":"Chrome","type":"runtime","version":"108.0.5359.215"},"device":{"arch":"x64","family":"Desktop","language":"en-US","screen_density":1.5,"screen_resolution":"2559x1599","memory_size":14513188864,"free_memory":7128723456,"processor_count":16,"cpu_description":"AMD Ryzen 7 5800H with Radeon Graphics","processor_frequency":4172},"node":{"name":"Node","type":"runtime","version":"16.17.1"},"runtime":{"name":"Electron","version":"22.3.26"}},"environment":"canary","release":"0.0.171","user":{"ip_address":"{{auto}}"},"tags":{"event.origin":"electron","event.environment":"javascript","event.process":"browser","event_type":"javascript"},"exception":{"values":[{"type":"TypeError","value":"Cannot read properties of undefined (reading 'replace')","stacktrace":{"frames":[{"filename":"app:///common/moduleUpdater.js","module":"moduleUpdater","function":"<anonymous>","lineno":71,"colno":33,"in_app":true},{"filename":"node:domain","module":"node:domain","function":"Events.emit","lineno":489,"colno":12,"in_app":false},{"filename":"node:events","module":"node:events","function":"Events.emit","lineno":513,"colno":28,"in_app":false},{"filename":"app:///app_bootstrap/splashScreen.js","module":"splashScreen","function":"Events.<anonymous>","lineno":177,"colno":7,"in_app":true},{"filename":"app:///app_bootstrap/splashScreen.js","module":"splashScreen","function":"launchMainWindow","lineno":435,"colno":10,"in_app":true},{"filename":"node:domain","module":"node:domain","function":"EventEmitter.emit","lineno":489,"colno":12,"in_app":false},{"filename":"node:events","module":"node:events","function":"EventEmitter.emit","lineno":513,"colno":28,"in_app":false},{"filename":"node:events","module":"node:events","function":"Object.onceWrapper","lineno":627,"colno":28,"in_app":false},{"filename":"app:///app_bootstrap/bootstrap.js","module":"bootstrap","function":"EventEmitter.<anonymous>","lineno":111,"colno":18,"in_app":true},{"filename":"/home/slava/.config/discordcanary/0.0.171/modules/discord_desktop_core/core.asar/app/index.js","module":"index","function":"Object.startup","lineno":33,"colno":32,"in_app":true,"pre_context":["    appSettings","  } = require('./bootstrapModules/appSettings');","  const Constants = require('./Constants');","  Constants.init(bootstrapModules.Constants);","  const appFeatures = require('./appFeatures');","  appFeatures.init();","  const GPUSettings = require('./GPUSettings');"],"context_line":"  bootstrapModules.GPUSettings.replace(GPUSettings);","post_context":["  const rootCertificates = require('./rootCertificates');","  rootCertificates.init();","  require('./discord_native/browser/accessibility');","  const app = require('./discord_native/browser/app');","  app.injectBuildInfo(buildInfo);","  app.injectModuleUpdater(moduleUpdater);","  app.injectUpdater(updater);"]}]},"mechanism":{"type":"generic","handled":true}}]},"event_id":"c2a0b91bcb994358833a9bf4c36b9a58","platform":"node","timestamp":1698872513.107,"breadcrumbs":[{"timestamp":1698872512.868,"category":"console","level":"log","message":"DiscordCanary 0.0.171"},{"timestamp":1698872512.937,"category":"electron","message":"app.will-finish-launching","type":"ui"},{"timestamp":1698872512.942,"category":"electron","message":"app.ready","type":"ui"},{"timestamp":1698872512.946,"category":"electron","message":"app.session-created","type":"ui"},{"timestamp":1698872512.946,"category":"console","level":"log","message":"Starting app."},{"timestamp":1698872512.948,"category":"console","level":"log","message":"Starting updater."},{"timestamp":1698872512.949,"category":"console","level":"log","message":"2023-11-01T21:01:52.949Z [Modules] Modules initializing"},{"timestamp":1698872512.949,"category":"console","level":"log","message":"2023-11-01T21:01:52.949Z [Modules] Distribution: remote"},{"timestamp":1698872512.949,"category":"console","level":"log","message":"2023-11-01T21:01:52.949Z [Modules] Host updates: disabled"},{"timestamp":1698872512.949,"category":"console","level":"log","message":"2023-11-01T21:01:52.949Z [Modules] Module updates: enabled"},{"timestamp":1698872512.949,"category":"console","level":"log","message":"2023-11-01T21:01:52.949Z [Modules] Module install path: /home/slava/.config/discordcanary/0.0.171/modules"},{"timestamp":1698872512.949,"category":"console","level":"log","message":"2023-11-01T21:01:52.949Z [Modules] Module installed file path: /home/slava/.config/discordcanary/0.0.171/modules/installed.json"},{"timestamp":1698872512.95,"category":"console","level":"log","message":"2023-11-01T21:01:52.949Z [Modules] Module download path: /home/slava/.config/discordcanary/0.0.171/modules/pending"},{"timestamp":1698872512.951,"category":"console","level":"log","message":"splashScreen.initSplash(false)"},{"timestamp":1698872512.956,"category":"electron","message":"app.web-contents-created","type":"ui"},{"timestamp":1698872512.957,"category":"electron","message":"app.browser-window-created","type":"ui"},{"timestamp":1698872512.961,"category":"electron","message":"renderer.load-url","type":"ui","data":{}},{"timestamp":1698872512.962,"category":"console","level":"log","message":"blackbox: 2023-11-01T21:01:52.962Z 0 \n\n----------------------------------------------"},{"timestamp":1698872512.973,"category":"console","level":"log","message":"blackbox: 2023-11-01T21:01:52.973Z 1 Discord starting: {\"releaseChannel\":\"canary\",\"version\":\"0.0.171\"}, modulepath: /home/slava/.config/discordcanary/0.0.171/modules"},{"timestamp":1698872512.985,"category":"console","level":"log","message":"blackbox: 2023-11-01T21:01:52.985Z 2 ✅ webContents.created web1 \"\""},{"timestamp":1698872512.987,"category":"console","level":"log","message":"blackbox: 2023-11-01T21:01:52.987Z 3 ✅ window.created win1 \"discord\""},{"timestamp":1698872513.006,"category":"electron","message":"app.gpu-info-update","type":"ui"},{"timestamp":1698872513.066,"category":"console","level":"log","message":"splashScreen: SPLASH_SCREEN_READY"},{"timestamp":1698872513.068,"category":"console","level":"log","message":"splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]"},{"timestamp":1698872513.068,"category":"electron","message":"window.show","type":"ui","data":{"id":1,"url":"app:///app_bootstrap/splash/index.html"}},{"timestamp":1698872513.069,"category":"console","level":"log","message":"2023-11-01T21:01:53.069Z [Modules] No updates to install"},{"timestamp":1698872513.069,"category":"console","level":"log","message":"splashScreen: no-pending-updates"},{"timestamp":1698872513.069,"category":"console","level":"log","message":"2023-11-01T21:01:53.069Z [Modules] Host is up to date."},{"timestamp":1698872513.069,"category":"console","level":"log","message":"2023-11-01T21:01:53.069Z [Modules] Checking for module updates at https://discord.com/api/modules/canary/versions.json"},{"timestamp":1698872513.069,"category":"console","level":"log","message":"splashScreen: checking-for-updates"},{"timestamp":1698872513.07,"category":"console","level":"log","message":"splashScreen.updateSplashState checking-for-updates checking-for-updates {}"},{"timestamp":1698872513.07,"category":"console","level":"log","message":"splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]"},{"timestamp":1698872513.073,"category":"electron","message":"window.focus","type":"ui","data":{"id":1,"url":"app:///app_bootstrap/splash/index.html"}},{"timestamp":1698872513.073,"category":"electron","message":"app.browser-window-focus","type":"ui"},{"timestamp":1698872513.073,"type":"http","category":"electron.net","data":{"url":"https://discord.com/api/modules/canary/versions.json?host_version=0.0.171&platform=linux&_=5662908","method":"GET","status_code":200}},{"timestamp":1698872513.075,"category":"console","level":"log","message":"2023-11-01T21:01:53.075Z [Modules] No module updates available."},{"timestamp":1698872513.076,"category":"console","level":"log","message":"splashScreen: update-check-finished true 0 false"},{"timestamp":1698872513.076,"category":"console","level":"log","message":"splashScreen.launchMainWindow: false"},{"timestamp":1698872513.081,"category":"console","level":"error","message":"fatal: TypeError: Cannot read properties of undefined (reading 'replace')\nTypeError: Cannot read properties of undefined (reading 'replace')\n    at Object.startup (/home/slava/.config/discordcanary/0.0.171/modules/discord_desktop_core/core.asar/app/index.js:33:32)\n    at EventEmitter.<anonymous> (/nix/store/dliidl8h364d0ga2gbq63x49vhg7vikh-discord-canary-0.0.171/opt/DiscordCanary/resources/app.asar/app_bootstrap/bootstrap.js:111:18)\n    at Object.onceWrapper (node:events:627:28)\n    at EventEmitter.emit (node:events:513:28)\n    at EventEmitter.emit (node:domain:489:12)\n    at launchMainWindow (/nix/store/dliidl8h364d0ga2gbq63x49vhg7vikh-discord-canary-0.0.171/opt/DiscordCanary/resources/app.asar/app_bootstrap/splashScreen.js:435:10)\n    at Events.<anonymous> (/nix/store/dliidl8h364d0ga2gbq63x49vhg7vikh-discord-canary-0.0.171/opt/DiscordCanary/resources/app.asar/app_bootstrap/splashScreen.js:177:7)\n    at Events.emit (node:events:513:28)\n    at Events.emit (node:domain:489:12)\n    at /nix/store/dliidl8h364d0ga2gbq63x49vhg7vikh-discord-canary-0.0.171/opt/DiscordCanary/resources/app.asar/common/moduleUpdater.js:71:33"}],"sdkProcessingMetadata":{"dynamicSamplingContext":{"environment":"canary","release":"0.0.171","public_key":"1a27a96457b24ff286a000266c573919","trace_id":"48f43fb24ded4896a36d0c04b09eeaa0"},"propagationContext":{"traceId":"48f43fb24ded4896a36d0c04b09eeaa0","spanId":"81bea75ddbfbfab5"}},"modules":{"mkdirp":"0.5.5","rimraf":"2.7.1","glob":"7.1.7","fs.realpath":"1.0.0","minimatch":"3.1.2","brace-expansion":"1.1.11","concat-map":"0.0.1","balanced-match":"1.0.2","inherits":"2.0.4","path-is-absolute":"1.0.1","inflight":"1.0.6","wrappy":"1.0.2","once":"1.4.0","yauzl":"2.10.0","fd-slicer":"1.1.0","pend":"1.2.0","buffer-crc32":"0.2.13","request":"2.88.0","extend":"3.0.2","tough-cookie":"2.4.3","psl":"1.8.0","json-stringify-safe":"5.0.1","safe-buffer":"5.2.1","aws-sign2":"0.7.0","aws4":"1.11.0","http-signature":"1.2.0","assert-plus":"1.0.0","sshpk":"1.16.1","safer-buffer":"2.1.2","asn1":"0.2.4","ecc-jsbn":"0.1.2","jsbn":"0.1.1","tweetnacl":"0.14.5","jsprim":"1.4.1","extsprintf":"1.3.0","verror":"1.10.0","core-util-is":"1.0.2","json-schema":"0.2.3","mime-types":"2.1.32","mime-db":"1.49.0","caseless":"0.12.0","forever-agent":"0.6.1","form-data":"2.3.3","combined-stream":"1.0.8","delayed-stream":"1.0.0","asynckit":"0.4.0","isstream":"0.1.2","is-typedarray":"1.0.0","qs":"6.5.3","har-validator":"5.1.5","ajv":"6.12.6","uri-js":"4.4.1","fast-deep-equal":"3.1.3","json-schema-traverse":"0.4.1","fast-json-stable-stringify":"2.1.0","har-schema":"2.0.0","uuid":"3.4.0","oauth-sign":"0.9.0","tunnel-agent":"0.6.0","performance-now":"2.1.0","https-proxy-agent":"5.0.1","ms":"2.1.2","agent-base":"6.0.2","lru_map":"0.3.3","cookie":"0.5.0","deepmerge":"4.3.0"},"extra":{"release_channel":"canary","sentry":{"environment":"canary","release":"0.0.171"},"wm":"KDE,unknown"}}
blackbox: 2023-11-01T21:01:53.140Z 5 ✅ webContents.did-finish-load web1
blackbox: 2023-11-01T21:01:55.598Z 6 window.close win1
blackbox: 2023-11-01T21:01:55.605Z 7 webContents.destroyed web1
```
### Notify maintainers
@MP2E @Scrumplex @artturin @infinidoge @jopejoe1

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231026.63678e9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-22.11"`
 - channels(slava): `""`
 - nixpkgs: `/nix/store/35dcag44a0ymww0vy0s4jjgxwpv9g62d-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264888
