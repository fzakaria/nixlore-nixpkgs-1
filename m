From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] unofficial-homestuck-collection: init at 2.7.2
Date: Sat, 05 Apr 2025 05:47:44 +0000
Message-ID: <395534.r2744631870@nixpkgs.nixlore.dev>
In-Reply-To: <395534@nixpkgs.nixlore.dev>
References: <395534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395534#pullrequestreview-2744631870
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

it fails to start with this error:
```
22:45:55.233 (ElectronMain) › Disabling hardware acceleration
22:45:55.241 (ElectronMain) › null
22:45:55.249 (ElectronMain) › TypeError [ERR_INVALID_ARG_TYPE]: The "path" argument must be of type string. Received type undefined
    at validateString (internal/validators.js:112:11)
    at Object.join (path.js:1039:7)
    at getFlashPath (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:46949:24)
    at Module.<anonymous> (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:46961:21)
    at __webpack_require__ (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:26:30)
    at Object.<anonymous> (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:17365:18)
    at __webpack_require__ (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:26:30)
    at /nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:138:18
    at Object.<anonymous> (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:141:10)
    at Module._compile (internal/modules/cjs/loader.js:967:30)
22:45:55.249 (ElectronMain) › Loading check failed, loading setup mode
22:45:55.255 (ElectronMain) › Deferring app version checks until initial configuration is complete.
22:45:55.256 (ElectronMain) › Loading archive
(node:947408) UnhandledPromiseRejectionWarning: Error: No reference to asset directory
    at loadArchiveData (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:46879:24)
    at Module.<anonymous> (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:47082:3)
    at __webpack_require__ (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:26:30)
    at Object.<anonymous> (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:17365:18)
    at __webpack_require__ (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:26:30)
    at /nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:138:18
    at Object.<anonymous> (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:141:10)
    at Module._compile (internal/modules/cjs/loader.js:967:30)
    at Object.Module._extensions..js (internal/modules/cjs/loader.js:1004:10)
    at Module.load (internal/modules/cjs/loader.js:815:32)
(node:947408) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). (rejection id: 2)
(node:947408) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
22:45:58.248 (ElectronMain) › Loading archive
22:45:58.251 (ElectronMain) › Error reloading archive Error: No reference to asset directory
    at loadArchiveData (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:46879:24)
    at IpcMainImpl.<anonymous> (/nix/store/98c77kpalkydzgipn8yshfdj0kk7v2g6-unofficial-homestuck-collection-2.5.7-extracted/resources/app.asar/background.js:47099:23)
    at IpcMainImpl.emit (events.js:223:5)
    at WebContents.<anonymous> (electron/js2c/browser_init.js:173:8274)
    at WebContents.emit (events.js:223:5)
[947408:0404/224559.070771:FATAL:gpu_data_manager_impl_private.cc(439)] GPU process isn't usable. Goodbye.
```
