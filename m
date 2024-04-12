From: "Thatoo" <Thatoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefoxpwa : No such file or directory (os error 2)
Date: Fri, 12 Apr 2024 08:22:28 +0000
Message-ID: <302431.c2051261887@nixpkgs.nixlore.dev>
In-Reply-To: <302431@nixpkgs.nixlore.dev>
References: <302431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302431#issuecomment-2051261887
X-GitHub-Login: Thatoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firefoxpwa.log : 

```
Caused by:
    No such file or directory (os error 2)
08:18:35 [INFO] Connection established: ["/nix/store/qdi0ykbv8qbnb9mk5aqjr0218g6d63vw-firefoxpwa-2.11.1/bin/firefoxpwa-connector", "/nix/store/6mi9apwyql6sirwsccgqv23avw5aqpwd-firefox-124.0.2/lib/mozilla/native-messaging-hosts/firefoxpwa.json", "firefoxpwa@filips.si"]
08:18:35 [INFO] Received a request: GetSystemVersions(GetSystemVersions)
08:18:35 [INFO] Processed the request: SystemVersions { firefoxpwa: Some("2.11.1"), firefox: Some("113.0.2"), _7zip: None }
08:18:35 [INFO] Sent a response
08:18:35 [INFO] Connection established: ["/nix/store/qdi0ykbv8qbnb9mk5aqjr0218g6d63vw-firefoxpwa-2.11.1/bin/firefoxpwa-connector", "/nix/store/6mi9apwyql6sirwsccgqv23avw5aqpwd-firefox-124.0.2/lib/mozilla/native-messaging-hosts/firefoxpwa.json", "firefoxpwa@filips.si"]
08:18:35 [INFO] Received a request: GetProfileList(GetProfileList)
08:18:35 [INFO] Processed the request: ProfileList({Ulid(0): Profile { ulid: Ulid(0), name: Some("Default"), description: Some("Default profile for all web apps"), sites: [] }, Ulid(2070313890124831775813507290021981675): Profile { ulid: Ulid(2070313890124831775813507290021981675), name: Some("Netxcloud"), description: None, sites: [Ulid(2070313890796545773615676478447194990)] }})
08:18:35 [INFO] Sent a response
08:18:35 [INFO] Connection established: ["/nix/store/qdi0ykbv8qbnb9mk5aqjr0218g6d63vw-firefoxpwa-2.11.1/bin/firefoxpwa-connector", "/nix/store/6mi9apwyql6sirwsccgqv23avw5aqpwd-firefox-124.0.2/lib/mozilla/native-messaging-hosts/firefoxpwa.json", "firefoxpwa@filips.si"]
08:18:35 [INFO] Received a request: GetSiteList(GetSiteList)
08:18:35 [INFO] Processed the request: SiteList({Ulid(2070313890796545773615676478447194990): Site { ulid: Ulid(2070313890796545773615676478447194990), profile: Ulid(2070313890124831775813507290021981675), config: SiteConfig { name: Some("Netxcloud"), description: Some("Boîte à outils en ligne"), start_url: None, icon_url: None, document_url: Url { scheme: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("DOMAINE.NAME")), port: None, path: "/apps/files/files", query: None, fragment: None }, manifest_url: Url { scheme: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("DOMAINE.NAME")), port: None, path: "/apps/theming/manifest/files", query: Some("v=1c631757"), fragment: None }, categories: Some(["office", "calendar", "email", "presentation", "spreadsheet", "file-transfer", "remote-access", "productivity"]), keywords: None, enabled_url_handlers: [], enabled_protocol_handlers: [], custom_protocol_handlers: [], launch_on_login: false, launch_on_browser: false }, manifest: WebAppManifest { start_url: Absolute(Url { schem

Nothing in the other two files
e: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("DOMAINE.NAME")), port: None, path: "/apps/files/", query: None, fragment: None }), scope: Absolute(Url { scheme: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("DOMAINE.NAME")), port: None, path: "/apps/files/", query: None, fragment: None }), name: Some("Files - Nextcloud"), short_name: Some("Files"), description: Some("File Management"), categories: [], keywords: [], dir: Auto, lang: None, display: Standalone, orientation: Any, background_color: Some(Color { r: 0.8784313725490196, g: 0.0, b: 0.30196078431372547, a: 1.0 }), theme_color: Some(Color { r: 0.8784313725490196, g: 0.0, b: 0.30196078431372547, a: 1.0 }), iarc_rating_id: None, prefer_related_applications: false, related_applications: [], protocol_handlers: [], shortcuts: [], share_target: None, icons: [IconResource { src: Absolute(Url { scheme: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("DOMAINE.NAME")), port: None, path: "/apps/theming/icon/files", query: Some("v=10"), fragment: None }), type: Some("image/png"), sizes: {Fixed(512, 512)}, purpose: {Any}, label: None }, IconResource { src: Absolute(Url { scheme: "https", cannot_be_a_base: false, username: "", password: None, host: Some(Domain("DOMAINE.NAME")), port: None, path: "/apps/theming/favicon/files", query: Some("v=10"), fragment: None }), type: Some("image/svg+xml"), sizes: {Fixed(16, 16)}, purpose: {Any}, label: None }], screenshots: [] } }})
08:18:35 [INFO] Sent a response
08:18:35 [INFO] Connection established: ["/nix/store/qdi0ykbv8qbnb9mk5aqjr0218g6d63vw-firefoxpwa-2.11.1/bin/firefoxpwa-connector", "/nix/store/6mi9apwyql6sirwsccgqv23avw5aqpwd-firefox-124.0.2/lib/mozilla/native-messaging-hosts/firefoxpwa.json", "firefoxpwa@filips.si"]
08:18:35 [INFO] Received a request: GetConfig(GetConfig)
08:18:35 [INFO] Processed the request: Config(Config { always_patch: false, runtime_enable_wayland: false, runtime_use_xinput2: false, runtime_use_portals: false })
08:18:35 [INFO] Sent a response
08:18:35 [INFO] Connection established: ["/nix/store/qdi0ykbv8qbnb9mk5aqjr0218g6d63vw-firefoxpwa-2.11.1/bin/firefoxpwa-connector", "/nix/store/6mi9apwyql6sirwsccgqv23avw5aqpwd-firefox-124.0.2/lib/mozilla/native-messaging-hosts/firefoxpwa.json", "firefoxpwa@filips.si"]
08:18:35 [INFO] Received a request: GetProfileList(GetProfileList)
08:18:35 [INFO] Processed the request: ProfileList({Ulid(0): Profile { ulid: Ulid(0), name: Some("Default"), description: Some("Default profile for all web apps"), sites: [] }, Ulid(2070313890124831775813507290021981675): Profile { ulid: Ulid(2070313890124831775813507290021981675), name: Some("Netxcloud"), description: None, sites: [Ulid(2070313890796545773615676478447194990)] }})
08:18:35 [INFO] Sent a response
08:18:40 [INFO] Connection established: ["/nix/store/qdi0ykbv8qbnb9mk5aqjr0218g6d63vw-firefoxpwa-2.11.1/bin/firefoxpwa-connector", "/nix/store/6mi9apwyql6sirwsccgqv23avw5aqpwd-firefox-124.0.2/lib/mozilla/native-messaging-hosts/firefoxpwa.json", "firefoxpwa@filips.si"]
08:18:40 [INFO] Received a request: LaunchSite(LaunchSite { id: Ulid(2070313890796545773615676478447194990), url: [] })
08:18:40 [INFO] Launching the web app
08:18:40 [ERROR] Failed to process request

Caused by:
    No such file or directory (os error 2)
08:18:40 [INFO] Sent a response
```

firefoxpwa-stderr.log : 

`08:18:40 [INFO] Launching the web app`

firefoxpwa-stdout.log : empty
