From: "JeremyKennedy" <JeremyKennedy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ledger-live-desktop: ERR failed loading file
Date: Fri, 18 Jul 2025 01:25:52 +0000
Message-ID: <425116.c3086247620@nixpkgs.nixlore.dev>
In-Reply-To: <425116@nixpkgs.nixlore.dev>
References: <425116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425116#issuecomment-3086247620
X-GitHub-Login: JeremyKennedy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting the same issue. Here are the complete logs.

```
❯ ledger-live-desktop
Ledger Live 2.118.1
Ledger Live version: 2.118.1 { type: 'system-info' }
Logs console display setup (main process): {"everyLogs":false,"filters":[]}
WARNING: radv is not a conformant Vulkan implementation, testing use only.
[524356:0717/212520.022081:ERROR:angle_platform_impl.cc(44)] ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
ERR: ImageEGL.cpp:112 (operator()): eglCreateImage failed with 0x00003009
[524356:0717/212520.022147:ERROR:scoped_egl_image.cc(23)] Failed to create EGLImage: EGL_SUCCESS
[524356:0717/212520.022182:ERROR:native_pixmap_egl_binding.cc(113)] Unable to initialize binding from pixmap
[524356:0717/212520.022217:ERROR:ozone_image_backing.cc(331)] OzoneImageBacking::ProduceSkiaGanesh failed to create GL representation
[524356:0717/212520.022243:ERROR:shared_image_manager.cc(231)] SharedImageManager::ProduceSkia: Trying to produce a Skia representation from an incompatible backing: OzoneImageBacking
[524356:0717/212520.022285:ERROR:gpu_service_impl.cc(1164)] Exiting GPU process because some drivers can't recover from errors. GPU process will restart shortly.
[524301:0717/212520.028910:ERROR:gpu_process_host.cc(1007)] GPU process exited unexpectedly: exit_code=8704
SENTRY REPORT {
  contexts: {
    trace: {
      trace_id: 'f7ee087085634930b745c7c189d9a937',
      span_id: 'a00752833f481b30'
    },
    app: {
      app_start_time: '2025-07-18T01:25:19.670Z',
      app_memory: 300109824,
      free_memory: 42862362624,
      app_name: 'Ledger Live',
      app_version: '2.118.1',
      build_type: undefined,
      app_arch: 'x64'
    },
    browser: { name: 'Chrome' },
    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },
    device: {
      boot_time: '2025-07-16T01:45:45.215Z',
      arch: 'x64',
      memory_size: 66528362496,
      free_memory: 42862362624,
      processor_count: 32,
      cpu_description: 'AMD Ryzen 9 7950X3D 16-Core Processor',
      processor_frequency: 4865,
      family: 'Desktop',
      screen_density: 1,
      screen_resolution: '2560x1440'
    },
    node: { name: 'Node', type: 'runtime', version: '20.16.0' },
    runtime: { name: 'Electron', version: '32.0.2' },
    os: { kernel_version: '6.15.5', name: 'Linux' },
    culture: { locale: 'en-CA', timezone: 'America/New_York' },
    cloud_resource: {}
  },
  environment: 'production',
  release: '2.118.1',
  tags: {
    'event.origin': 'electron',
    'event.environment': 'javascript',
    'event.process': 'GPU',
    git_commit: '3c562da',
    osType: 'Linux',
    osRelease: '6.15.5',
    process: '/nix/store/r682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted/ledger-live-desktop'
  },
  event_id: '1f0db8e357c44e2fba9a899ee2f9ff51',
  level: 'warning',
  message: "'GPU' process exited with 'abnormal-exit'",
  platform: 'node',
  timestamp: 1752801920.029,
  sdk: {
    integrations: [
      'SentryMinidump',      'ElectronBreadcrumbs',
      'ElectronNet',         'ElectronContext',
      'ChildProcess',        'NormalizePaths',
      'OnUncaughtException', 'PreloadInjection',
      'AdditionalContext',   'Screenshots',
      'InboundFilters',      'FunctionToString',
      'LinkedErrors',        'Console',
      'NodeFetch',           'OnUnhandledRejection',
      'ContextLines',        'LocalVariablesAsync',
      'Context',             'MainProcessSession'
    ]
  },
  user: { id: 'ab9e0691-343b-44c6-bad8-ab9da14acc46' },
  breadcrumbs: [
    {
      timestamp: 1752801919.819,
      category: 'console',
      level: 'log',
      message: 'Ledger Live 2.118.1'
    },
    {
      timestamp: 1752801919.82,
      category: 'console',
      level: 'log',
      message: "Ledger Live version: 2.118.1 { type: 'system-info' }"
    },
    {
      timestamp: 1752801919.827,
      category: 'console',
      level: 'log',
      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'
    },
    {
      timestamp: 1752801919.83,
      category: 'electron',
      message: 'app.before-quit',
      type: 'ui'
    },
    {
      timestamp: 1752801919.83,
      category: 'electron',
      message: 'app.will-quit',
      type: 'ui'
    },
    {
      timestamp: 1752801919.914,
      category: 'electron',
      message: 'app.will-finish-launching',
      type: 'ui'
    },
    {
      timestamp: 1752801919.916,
      category: 'electron',
      message: 'app.ready',
      type: 'ui'
    },
    {
      timestamp: 1752801919.922,
      category: 'electron',
      message: 'app.session-created',
      type: 'ui'
    },
    {
      timestamp: 1752801919.99,
      category: 'electron',
      message: 'app.web-contents-created',
      type: 'ui'
    },
    {
      timestamp: 1752801919.991,
      category: 'electron',
      message: 'app.browser-window-created',
      type: 'ui'
    },
    {
      timestamp: 1752801920.014,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1752801920.029,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    }
  ],
  sdkProcessingMetadata: {
    dynamicSamplingContext: {
      environment: 'production',
      release: '2.118.1',
      public_key: '5729b6ee405f416a8998ae4d43c87d58',
      trace_id: 'f7ee087085634930b745c7c189d9a937'
    }
  }
}
WARNING: radv is not a conformant Vulkan implementation, testing use only.
This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). The promise rejected with the reason:
Error: ERR_FAILED (-2) loading 'file:///nix/store/r682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted/resources/app.asar/.webpack/index.html?appDirname=%2Fnix%2Fstore%2Fr682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted%2Fresources%2Fapp.asar%2F.webpack&theme=null&appLocale=en-GB&systemLocale=en-CA'
    at rejectAndCleanup (node:electron/js2c/browser_init:2:79423)
    at finishListener (node:electron/js2c/browser_init:2:79585)
    at WebContents.stopLoadingListener (node:electron/js2c/browser_init:2:79972)
    at WebContents.emit (node:events:531:35)
    at n.emit (/nix/store/r682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted/resources/app.asar/.webpack/main.bundle.js:40:16563)
    at WebContents.callbackTrampoline (node:internal/async_hooks:130:17)
SENTRY REPORT {
  contexts: {
    trace: {
      trace_id: 'f7ee087085634930b745c7c189d9a937',
      span_id: 'a00752833f481b30'
    },
    app: {
      app_start_time: '2025-07-18T01:25:19.670Z',
      app_memory: 414662656,
      free_memory: 42763493376,
      app_name: 'Ledger Live',
      app_version: '2.118.1',
      build_type: undefined,
      app_arch: 'x64'
    },
    browser: { name: 'Chrome' },
    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },
    device: {
      boot_time: '2025-07-16T01:45:45.215Z',
      arch: 'x64',
      memory_size: 66528362496,
      free_memory: 42763988992,
      processor_count: 32,
      cpu_description: 'AMD Ryzen 9 7950X3D 16-Core Processor',
      processor_frequency: 4865,
      family: 'Desktop',
      screen_density: 1,
      screen_resolution: '2560x1440'
    },
    node: { name: 'Node', type: 'runtime', version: '20.16.0' },
    runtime: { name: 'Electron', version: '32.0.2' },
    os: { kernel_version: '6.15.5', name: 'Linux' },
    culture: { locale: 'en-CA', timezone: 'America/New_York' },
    cloud_resource: {}
  },
  environment: 'production',
  release: '2.118.1',
  tags: {
    'event.origin': 'electron',
    'event.environment': 'javascript',
    'event.process': 'browser',
    git_commit: '3c562da',
    osType: 'Linux',
    osRelease: '6.15.5',
    process: '/nix/store/r682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted/ledger-live-desktop'
  },
  exception: { values: [ [Object] ] },
  event_id: '40686a9fe3114f80961d5b48e7583e39',
  platform: 'node',
  timestamp: 1752801920.108,
  sdk: {
    integrations: [
      'SentryMinidump',      'ElectronBreadcrumbs',
      'ElectronNet',         'ElectronContext',
      'ChildProcess',        'NormalizePaths',
      'OnUncaughtException', 'PreloadInjection',
      'AdditionalContext',   'Screenshots',
      'InboundFilters',      'FunctionToString',
      'LinkedErrors',        'Console',
      'NodeFetch',           'OnUnhandledRejection',
      'ContextLines',        'LocalVariablesAsync',
      'Context',             'MainProcessSession'
    ]
  },
  extra: { unhandledPromiseRejection: true },
  user: { id: 'ab9e0691-343b-44c6-bad8-ab9da14acc46' },
  breadcrumbs: [
    {
      timestamp: 1752801919.819,
      category: 'console',
      level: 'log',
      message: 'Ledger Live 2.118.1'
    },
    {
      timestamp: 1752801919.82,
      category: 'console',
      level: 'log',
      message: "Ledger Live version: 2.118.1 { type: 'system-info' }"
    },
    {
      timestamp: 1752801919.827,
      category: 'console',
      level: 'log',
      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'
    },
    {
      timestamp: 1752801919.83,
      category: 'electron',
      message: 'app.before-quit',
      type: 'ui'
    },
    {
      timestamp: 1752801919.83,
      category: 'electron',
      message: 'app.will-quit',
      type: 'ui'
    },
    {
      timestamp: 1752801919.914,
      category: 'electron',
      message: 'app.will-finish-launching',
      type: 'ui'
    },
    {
      timestamp: 1752801919.916,
      category: 'electron',
      message: 'app.ready',
      type: 'ui'
    },
    {
      timestamp: 1752801919.922,
      category: 'electron',
      message: 'app.session-created',
      type: 'ui'
    },
    {
      timestamp: 1752801919.99,
      category: 'electron',
      message: 'app.web-contents-created',
      type: 'ui'
    },
    {
      timestamp: 1752801919.991,
      category: 'electron',
      message: 'app.browser-window-created',
      type: 'ui'
    },
    {
      timestamp: 1752801920.014,
      category: 'electron',
      message: 'app.gpu-info-update',
      type: 'ui'
    },
    {
      timestamp: 1752801920.029,
      category: 'electron',
      message: 'app.child-process-gone',
      type: 'ui'
    },
    {
      timestamp: 1752801920.03,
      type: 'process',
      category: 'child-process',
      message: "'GPU' process exited with 'abnormal-exit'",
      level: 'warning',
      data: [Object]
    },
    {
      timestamp: 1752801920.032,
      category: 'console',
      level: 'log',
      message: 'SENTRY REPORT {\n' +
        '  contexts: {\n' +
        '    trace: {\n' +
        "      trace_id: 'f7ee087085634930b745c7c189d9a937',\n" +
        "      span_id: 'a00752833f481b30'\n" +
        '    },\n' +
        '    app: {\n' +
        "      app_start_time: '2025-07-18T01:25:19.670Z',\n" +
        '      app_memory: 300109824,\n' +
        '      free_memory: 42862362624,\n' +
        "      app_name: 'Ledger Live',\n" +
        "      app_version: '2.118.1',\n" +
        '      build_type: undefined,\n' +
        "      app_arch: 'x64'\n" +
        '    },\n' +
        "    browser: { name: 'Chrome' },\n" +
        "    chrome: { name: 'Chrome', type: 'runtime', version: '128.0.6613.84' },\n" +
        '    device: {\n' +
        "      boot_time: '2025-07-16T01:45:45.215Z',\n" +
        "      arch: 'x64',\n" +
        '      memory_size: 66528362496,\n' +
        '      free_memory: 42862362624,\n' +
        '      processor_count: 32,\n' +
        "      cpu_description: 'AMD Ryzen 9 7950X3D 16-Core Processor',\n" +
        '      processor_frequency: 4865,\n' +
        "      family: 'Desktop',\n" +
        '      screen_density: 1,\n' +
        "      screen_resolution: '2560x1440'\n" +
        '    },\n' +
        "    node: { name: 'Node', type: 'runtime', version: '20.16.0' },\n" +
        "    runtime: { name: 'Electron', version: '32.0.2' },\n" +
        "    os: { kernel_version: '6.15.5', name: 'Linux' },\n" +
        "    culture: { locale: 'en-CA', timezone: 'America/New_York' },\n" +
        '    cloud_resource: {}\n' +
        '  },\n' +
        "  environment: 'production',\n" +
        "  release: '2.118.1',\n" +
        '  tags: {\n' +
        "    'event.origin': 'electron',\n" +
        "    'event.environment': 'javascript',\n" +
        "    'event.process': 'GPU',\n" +
        "    git_commit: '3c562da',\n" +
        "    osType: 'Linux',\n" +
        "    osRelease: '6.15.5',\n" +
        "    process: '/nix/store/r682xbmwrdrwwxgmdbdis347flgk4hnn-ledger-live-desktop-2.118.1-extracted/ledger-live-desktop'\n" +
        '  },\n' +
        "  event_id: '1f0db8e357c44e2fba9a899ee2f9ff51',\n" +
        "  level: 'warning',\n" +
        `  message: "'GPU' process exited with 'abnormal-exit'",\n` +
        "  platform: 'node',\n" +
        '  timestamp: 1752801920.029,\n' +
        '  sdk: {\n' +
        '    integrations: [\n' +
        "      'SentryMinidump',      'ElectronBreadcrumbs',\n" +
        "      'ElectronNet',         'ElectronContext',\n" +
        "      'ChildProcess',        'NormalizePaths',\n" +
        "      'OnUncaughtException', 'PreloadInjection',\n" +
        "      'AdditionalContext',   'Screenshots',\n" +
        "      'InboundFilters',      'FunctionToString',\n" +
        "      'LinkedErrors',        'Console',\n" +
        "      'NodeFetch',           'OnUnhandledRejection',\n" +
        "      'ContextLines',        'LocalVariablesAsync',\n" +
        "      'Context',             'MainProcessSession'\n" +
        '    ]\n' +
        '  },\n' +
        "  user: { id: 'ab9e0691-343b-44c6-bad8-ab9da14acc46' },\n" +
        '  breadcrumbs: [\n' +
        '    {\n' +
        '      timestamp: 1752801919.819,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        "      message: 'Ledger Live 2.118.1'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.82,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: "Ledger Live version: 2.118.1 { type: 'system-info' }"\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.827,\n' +
        "      category: 'console',\n" +
        "      level: 'log',\n" +
        `      message: 'Logs console display setup (main process): {"everyLogs":false,"filters":[]}'\n` +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.83,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.before-quit',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.83,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.will-quit',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.914,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.will-finish-launching',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.916,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.ready',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.922,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.session-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.99,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.web-contents-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801919.991,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.browser-window-created',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801920.014,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.gpu-info-update',\n" +
        "      type: 'ui'\n" +
        '    },\n' +
        '    {\n' +
        '      timestamp: 1752801920.029,\n' +
        "      category: 'electron',\n" +
        "      message: 'app.child-process-gone',\n" +
        "      type: 'ui'\n" +
        '    }\n' +
        '  ],\n' +
        '  sdkProcessingMetadata: {\n' +
        '    dynamicSamplingContext: {\n' +
        "      environment: 'production',\n" +
        "      release: '2.118.1',\n" +
        "      public_key: '5729b6ee405f416a8998ae4d43c87d58',\n" +
        "      trace_id: 'f7ee087085634930b745c7c189d9a937'\n" +
        '    }\n' +
        '  }\n' +
        '}'
    },
    {
      timestamp: 1752801920.104,
      category: 'electron',
      message: 'window.closed',
      type: 'ui',
      data: {}
    },
    {
      timestamp: 1752801920.104,
      category: 'electron',
      message: 'app.quit',
      type: 'ui'
    },
    {
      timestamp: 1752801920.106,
      category: 'electron',
      message: 'renderer.destroyed',
      type: 'ui',
      data: {}
    }
  ],
  sdkProcessingMetadata: {
    dynamicSamplingContext: {
      environment: 'production',
      release: '2.118.1',
      public_key: '5729b6ee405f416a8998ae4d43c87d58',
      trace_id: 'f7ee087085634930b745c7c189d9a937'
    }
  }
}
```
