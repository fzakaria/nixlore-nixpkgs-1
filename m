From: "rastarr" <rastarr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wechat-uos - we cannot download file license.tar.gz automatically
Date: Thu, 17 Oct 2024 09:40:01 +0000
Message-ID: <349245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349245
X-GitHub-Login: rastarr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
running nix-shell -p wechat-uos I get output of - 
```
      >
       > ***
       > Unfortunately, we cannot download file license.tar.gz automatically.
       > Please go to https://www.uniontech.com to download it yourself, and add it to the Nix store
       > using either
       >   nix-store --add-fixed sha256 license.tar.gz
       > or
       >   nix-prefetch-url --type sha256 file:///path/to/license.tar.gz
       >
       > ***
       >
       For full logs, run 'nix log /nix/store/pl2gh2ln89v6i6w4j6dzzxa27gnvgkdr-license.tar.gz.drv'.
```
But then going to https://www.uniontech.com/ I then get a page displaying - 
```
Blocked
Sorry, your access is blocked because the URL you visited may pose a security threat to the website.
If you are accessing the site normally, please contact the administrator of the business system to add whitespace or other methods to handle the issue.
Your request ID is: ac11000117291578751534612e5675
```
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.13, NixOS, 24.11 (Vicuna), 24.11.20241009.5633bcf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `/nix/store/60sn02zhawl3kwn0r515zff3h6hg6ydz-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349245
