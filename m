From: "BruceBoterf" <BruceBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 01 Nov 2023 19:04:46 +0000
Message-ID: <264531.c1789498562@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1789498562
X-GitHub-Login: BruceBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
rm -rf ~/.config/Logseq/GPUCache 
removed '/home/mboterf/.config/Logseq/GPUCache/data_1'
removed '/home/mboterf/.config/Logseq/GPUCache/data_2'
removed '/home/mboterf/.config/Logseq/GPUCache/index'
removed '/home/mboterf/.config/Logseq/GPUCache/data_0'
removed '/home/mboterf/.config/Logseq/GPUCache/data_3'
removed directory '/home/mboterf/.config/Logseq/GPUCache'
```
error:
```
logseq
(rsapi) init loggers
14:03:19.765 › Logseq App(0.9.6) Starting... 
14:03:19.768 › restore proxy settings {:type "system"}
14:03:19.769 › set proxy to {:type "system"}
[65111:1101/140319.772187:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.portal.Settings.Read: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
14:03:21.035 › :electron.handler/watch-dir {:path "/home/mboterf/.logseq/config"}
14:03:21.144 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
14:03:21.145 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-blocks" "local" #js {:blocks-to-remove-set #js [], :blocks-to-add #js [#js {:id 20, :uuid "6542a0f9-65e9-4dd2-b397-f99a457321ab", :page 19, :content "---\ntitle: how to take dummy notes?\n---\n\n"} #js {:id 21, :uuid "5f713e91-8a3c-4b04-a33a-c39482428e2d", :page 19, :content "hello, i'm a block!\nid:: 5f713e91-8a3c-4b04-a33a-c39482428e2d"} #js {:id 22, :uuid "6542a0f9-40c6-41e3-a012-df10199bc6bd", :page 19, :content "i'm a child block!"} #js {:id 23, :uuid "6542a0f9-a99a-4f39-8c3d-b6d15b82044e", :page 19, :content "i'm another child block!"} #js {:id 24, :uuid "5f713ea8-8cba-403d-ac00-9964b1ec7190", :page 19, :content "hey, i'm another block!\nid:: 5f713ea8-8cba-403d-ac00-9964b1ec7190"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14534:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15419:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
14:03:21.148 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
14:03:21.148 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 19, :uuid "6542a0f9-2c6a-40fb-ae4f-6645e33956de", :content "$pfts_f6ld>$ how to take dummy notes? $<pfts_f6ld$ ---\ntitle: how to take dummy notes?\n---\n\n- hello, i'm a block!\n:properties:\n:id: 5f713e91-8a3c-4b04-a33a-c39482428e2d\n:end:\n    - i'm a child block!\n    - i'm another child block!\n- hey, i'm another block!\n:properties:\n:id: 5f713ea8-8cba-403d-ac00-9964b1ec7190\n:end:\n"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
14:03:21.231 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
14:03:21.231 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 12, :uuid "6542a0f9-0b98-467e-9dbe-465fab9f9e10", :content "$pfts_f6ld>$ contents $<pfts_f6ld$ -"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
14:03:21.279 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
14:03:21.279 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-blocks" "local" #js {:blocks-to-remove-set #js [], :blocks-to-add #js [#js {:id 32, :uuid "6542a0f9-0fcd-4e8e-a2b6-1ca7d159648f", :page 29, :content "you can also download our desktop app at https://github.com/logseq/logseq/releases"} #js {:id 33, :uuid "6542a0f9-0a3b-4b2a-8362-2f3ea746fca8", :page 29, :content "here are some tips that might be useful.\n#+begin_tip\nclick to edit any block.\ntype `enter` to create a new block.\ntype `shift+enter` to create a new line.\ntype `/` to show all the commands.\n#+end_tip"} #js {:id 34, :uuid "6542a0f9-3bb4-4fbf-a57b-6b8c8dbf4145", :page 29, :content "2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\nsome changes on the right sidebar, those referenced blocks will be changed too!"} #js {:id 35, :uuid "6542a0f9-d9b3-4110-a2ed-f51b83774010", :page 29, :content "1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_."} #js {:id 36, :uuid "6542a0f9-3b67-458e-901b-b0ed7dcf1ee8", :page 29, :content "of course, this is a #dummy tag."} #js {:id 37, :uuid "6542a0f9-f270-4c4a-bdd6-89a4b9350fcd", :page 29, :content "that's it! you can create more bullets or open a local directory to import some notes now!"} #js {:id 38, :uuid "6542a0f9-3c1b-457a-9ac3-206cdc3caa99", :page 29, :content "3. do you support tags?"} #js {:id 39, :uuid "6542a0f9-af22-472c-9c29-a0ef82e3522d", :page 29, :content "## hi, welcome to logseq!"} #js {:id 40, :uuid "6542a0f9-2894-4c63-8f0f-7f124705fa40", :page 29, :content "4. do you support tasks like todo/doing/done and priorities?"} #js {:id 41, :uuid "6542a0f9-836d-46ef-ba34-b16c6d98f246", :page 29, :content "done create a page"} #js {:id 42, :uuid "6542a0f9-edec-47a2-9033-da60d69d6953", :page 29, :content "canceled [#c] write a page with more than 1000 blocks"} #js {:id 43, :uuid "6542a0f9-70f2-4264-ad00-9ba11d739893", :page 29, :content "yes, type `/` and pick your favorite todo keyword or priority (a/b/c)."} #js {:id 44, :uuid "6542a0f9-e9a3-47d6-9bf7-f4f928a08fd5", :page 29, :content "((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference."} #js {:id 45, :uuid "6542a0f9-3f86-4ee6-95df-47ec6f0173e6", :page 29, :content "now [#a] a dummy tutorial on \"how to take dummy notes?\""} #js {:id 46, :uuid "6542a0f9-4401-4b12-a86a-44588aa01231", :page 29, :content "logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration."} #js {:id 47, :uuid "6542a0f9-9d2f-4f3c-85b1-9c69b26ee5f5", :page 29, :content "((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference."} #js {:id 30, :uuid "6542a0f9-6a88-44eb-8528-9a9a7de60d05", :page 29, :content "this is a 3 minute tutorial on how to use logseq. let's get started!"} #js {:id 31, :uuid "6542a0f9-7e30-4bfe-917c-3869c3d2f82b", :page 29, :content "later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n    {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14534:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15419:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
14:03:21.280 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
14:03:21.281 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 29, :uuid "6542a0f9-d6ed-439a-ac87-e5cf3503f9e5", :content "$pfts_f6ld>$ nov 1st, 2023 $<pfts_f6ld$ ## hi, welcome to logseq!\n- logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration.\n- this is a 3 minute tutorial on how to use logseq. let's get started!\n- here are some tips that might be useful.\n  #+begin_tip\n  click to edit any block.\n  type `enter` to create a new block.\n  type `shift+enter` to create a new line.\n  type `/` to show all the commands.\n  #+end_tip\n- 1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_.\n- 2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\n  some changes on the right sidebar, those referenced blocks will be changed too!\n\t- ((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference.\n\t- ((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference.\n- 3. do you support tags?\n\t- of course, this is a #dummy tag.\n- 4. do you support tasks like todo/doing/done and priorities?\n\t- yes, type `/` and pick your favorite todo keyword or priority (a/b/c).\n\t- now [#a] a dummy tutorial on \"how to take dummy notes?\"\n\t- later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n\t      {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}\n\t- done create a page\n\t- canceled [#c] write a page with more than 1000 blocks\n- that's it! you can create more bullets or open a local directory to import some notes now!\n- you can also download our desktop app at https://github.com/logseq/logseq/releases"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
[65111:1101/140321.968519:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[65111:1101/140321.968932:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[65111:1101/140321.969271:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
14:03:22.077 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
14:03:22.078 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set nil, :pages-to-add #js [#js {:id 19, :uuid "6542a0f9-0f23-4c37-a724-db842a26b75d", :content "$pfts_f6ld>$ how to take dummy notes? $<pfts_f6ld$ ---\ntitle: how to take dummy notes?\n---\n\n- hello, i'm a block!\n  id:: 5f713e91-8a3c-4b04-a33a-c39482428e2d\n\t- i'm a child block!\n\t- i'm another child block!\n- hey, i'm another block!\n  id:: 5f713ea8-8cba-403d-ac00-9964b1ec7190"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
   
```
  same error at the moment. @IogaMaster
