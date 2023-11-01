From: "BruceBoterf" <BruceBoterf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq window turns blank after launch
Date: Wed, 01 Nov 2023 18:46:23 +0000
Message-ID: <264531.c1789473520@nixpkgs.nixlore.dev>
In-Reply-To: <264531@nixpkgs.nixlore.dev>
References: <264531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264531#issuecomment-1789473520
X-GitHub-Login: BruceBoterf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

full command:
```
logseq
(rsapi) init loggers
13:45:25.849 › Logseq App(0.9.6) Starting... 
13:45:25.852 › restore proxy settings {:type "system"}
13:45:25.853 › set proxy to {:type "system"}
[55568:1101/134525.855595:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.portal.Settings.Read: object_path= /org/freedesktop/portal/desktop: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.portal.Desktop was not provided by any .service files
13:45:27.190 › :electron.handler/watch-dir {:path "/home/mboterf/.logseq/config"}
13:45:27.289 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
13:45:27.291 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-blocks" "local" #js {:blocks-to-remove-set #js [], :blocks-to-add #js [#js {:id 20, :uuid "65429cc7-6606-4ff7-9482-e2ff8c1c23ef", :page 19, :content "---\ntitle: how to take dummy notes?\n---\n\n"} #js {:id 21, :uuid "5f713e91-8a3c-4b04-a33a-c39482428e2d", :page 19, :content "hello, i'm a block!\nid:: 5f713e91-8a3c-4b04-a33a-c39482428e2d"} #js {:id 22, :uuid "65429cc7-c9a4-4b04-bbca-2799c7fa49a0", :page 19, :content "i'm a child block!"} #js {:id 23, :uuid "65429cc7-fba2-4928-a926-14381fdaf43b", :page 19, :content "i'm another child block!"} #js {:id 24, :uuid "5f713ea8-8cba-403d-ac00-9964b1ec7190", :page 19, :content "hey, i'm another block!\nid:: 5f713ea8-8cba-403d-ac00-9964b1ec7190"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14534:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15419:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
13:45:27.294 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
13:45:27.295 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 19, :uuid "65429cc7-293b-4ca7-8d56-35335076e24a", :content "$pfts_f6ld>$ how to take dummy notes? $<pfts_f6ld$ ---\ntitle: how to take dummy notes?\n---\n\n- hello, i'm a block!\n:properties:\n:id: 5f713e91-8a3c-4b04-a33a-c39482428e2d\n:end:\n    - i'm a child block!\n    - i'm another child block!\n- hey, i'm another block!\n:properties:\n:id: 5f713ea8-8cba-403d-ac00-9964b1ec7190\n:end:\n"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
13:45:27.340 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
13:45:27.340 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 12, :uuid "65429cc7-1b84-478b-a618-cda461c45a78", :content "$pfts_f6ld>$ contents $<pfts_f6ld$ -"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
13:45:27.384 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
13:45:27.384 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-blocks" "local" #js {:blocks-to-remove-set #js [], :blocks-to-add #js [#js {:id 32, :uuid "65429cc7-7681-496d-8864-b38bb3dcc15c", :page 29, :content "that's it! you can create more bullets or open a local directory to import some notes now!"} #js {:id 33, :uuid "65429cc7-e81c-456c-bdf5-31af85a8f71e", :page 29, :content "2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\nsome changes on the right sidebar, those referenced blocks will be changed too!"} #js {:id 34, :uuid "65429cc7-3af1-4f7e-b2a4-792cf7bf6d80", :page 29, :content "later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n    {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}"} #js {:id 35, :uuid "65429cc7-a12a-4467-b188-8fe679012173", :page 29, :content "you can also download our desktop app at https://github.com/logseq/logseq/releases"} #js {:id 36, :uuid "65429cc7-58ca-447a-afc8-27c618dfe822", :page 29, :content "4. do you support tasks like todo/doing/done and priorities?"} #js {:id 37, :uuid "65429cc7-2330-46bb-887c-00200d0389e7", :page 29, :content "1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_."} #js {:id 38, :uuid "65429cc7-39bb-44b8-9424-c4effc169e1c", :page 29, :content "((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference."} #js {:id 39, :uuid "65429cc7-b93f-4ad7-9bb9-641f8816e583", :page 29, :content "here are some tips that might be useful.\n#+begin_tip\nclick to edit any block.\ntype `enter` to create a new block.\ntype `shift+enter` to create a new line.\ntype `/` to show all the commands.\n#+end_tip"} #js {:id 40, :uuid "65429cc7-631c-4504-b8ca-3b26bf4fb105", :page 29, :content "done create a page"} #js {:id 41, :uuid "65429cc7-f895-4237-9a71-528844a2a037", :page 29, :content "now [#a] a dummy tutorial on \"how to take dummy notes?\""} #js {:id 42, :uuid "65429cc7-139b-49ef-a466-851c488c5f86", :page 29, :content "canceled [#c] write a page with more than 1000 blocks"} #js {:id 43, :uuid "65429cc7-33bc-4a6f-991a-f00679b4497b", :page 29, :content "3. do you support tags?"} #js {:id 44, :uuid "65429cc7-38b1-4c91-b587-c5c40c787c31", :page 29, :content "## hi, welcome to logseq!"} #js {:id 45, :uuid "65429cc7-8323-4394-91ca-61bc489231bf", :page 29, :content "of course, this is a #dummy tag."} #js {:id 46, :uuid "65429cc7-f3f1-4adb-8036-54457ec9d6d1", :page 29, :content "yes, type `/` and pick your favorite todo keyword or priority (a/b/c)."} #js {:id 47, :uuid "65429cc7-4c93-4ca9-aa3b-15a70f819044", :page 29, :content "this is a 3 minute tutorial on how to use logseq. let's get started!"} #js {:id 30, :uuid "65429cc7-2475-4004-8bc9-20416e0bbc56", :page 29, :content "((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference."} #js {:id 31, :uuid "65429cc7-e5d0-4a38-8764-022f4fb6593f", :page 29, :content "logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration."}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_blocks_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14534:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15419:63
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
13:45:27.385 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
13:45:27.386 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set #js [], :pages-to-add #js [#js {:id 29, :uuid "65429cc7-be9d-49ff-9519-89dbc6221c08", :content "$pfts_f6ld>$ nov 1st, 2023 $<pfts_f6ld$ ## hi, welcome to logseq!\n- logseq is a _privacy-first_, [open-source](https://github.com/logseq/logseq) platform for _knowledge_ management and collaboration.\n- this is a 3 minute tutorial on how to use logseq. let's get started!\n- here are some tips that might be useful.\n  #+begin_tip\n  click to edit any block.\n  type `enter` to create a new block.\n  type `shift+enter` to create a new line.\n  type `/` to show all the commands.\n  #+end_tip\n- 1. let's create a page called [[how to take dummy notes?]]. you can click it to go to that page, or you can `shift+click` to open it in the right sidebar! now you should see both _linked references_ and _unlinked references_.\n- 2. let's reference some blocks on [[how to take dummy notes?]], you can `shift+click` any block reference to open it in the right sidebar. try making\n  some changes on the right sidebar, those referenced blocks will be changed too!\n\t- ((5f713e91-8a3c-4b04-a33a-c39482428e2d)) : this is a block reference.\n\t- ((5f713ea8-8cba-403d-ac00-9964b1ec7190)) : this is another block reference.\n- 3. do you support tags?\n\t- of course, this is a #dummy tag.\n- 4. do you support tasks like todo/doing/done and priorities?\n\t- yes, type `/` and pick your favorite todo keyword or priority (a/b/c).\n\t- now [#a] a dummy tutorial on \"how to take dummy notes?\"\n\t- later [#a] check out this awesome video by [:a {:href \"https://twitter.com/shuomi3\" :target \"_blank\"} \"@shuomi3\"] on how to use logseq to take notes and organize your life!\n\t      {{youtube https://www.youtube.com/watch?v=bhhff0p9a80&ab_channel=shuomi}}\n\t- done create a page\n\t- canceled [#c] write a page with more than 1000 blocks\n- that's it! you can 
create more bullets or open a local directory to import some notes now!\n- you can also download our desktop app at https://github.com/logseq/logseq/releases"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)
[55568:1101/134528.069547:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.DBus.Properties.Get: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[55568:1101/134528.069916:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.UPower.GetDisplayDevice: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
[55568:1101/134528.070146:ERROR:object_proxy.cc(590)] Failed to call method: org.freedesktop.UPower.EnumerateDevices: object_path= /org/freedesktop/UPower: org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.UPower was not provided by any .service files
13:45:28.216 › Error: libstdc++.so.6: cannot open shared object file: No such file or directory: local
13:45:28.217 › IPC error:  {:event #object[Event [object Object]], :args #js ["transact-pages" "local" #js {:pages-to-remove-set nil, :pages-to-add #js [#js {:id 19, :uuid "65429cc7-c785-4f9a-8f29-80abacc38e67", :content "$pfts_f6ld>$ how to take dummy notes? $<pfts_f6ld$ ---\ntitle: how to take dummy notes?\n---\n\n- hello, i'm a block!\n  id:: 5f713e91-8a3c-4b04-a33a-c39482428e2d\n\t- i'm a child block!\n\t- i'm another child block!\n- hey, i'm another block!\n  id:: 5f713ea8-8cba-403d-ac00-9964b1ec7190"}]}]} Error: ENOENT: no such file or directory, unlink '/home/mboterf/.config/Logseq/search/local'
    at Object.unlinkSync (node:fs:1808:3)
    at $electron$search$open_db_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14451:316)
    at $electron$search$upsert_pages_BANG_$$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:14508:3)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15432:62
    at $JSCompiler_prototypeAlias$$.$cljs$core$IFn$_invoke$arity$2$ (/nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:9487:178)
    at /nix/store/8dvbmhy17ncvpwpwfxiyzj964brvcidr-logseq-0.9.6/share/logseq/resources/app/electron.js:15988:76
    at WebContents.<anonymous> (node:electron/js2c/browser_init:2:89549)
    at WebContents.emit (node:events:513:28)

```
