From: "naturallaw777" <naturallaw777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jitsi-Meet will not enable lobby feature.
Date: Thu, 21 Nov 2024 00:32:08 +0000
Message-ID: <357724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357724
X-GitHub-Login: naturallaw777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The Jitsi-Meet option `services.jitsi-meet.config` not enabling the lobby feature even though the lobby feature is enable in `services.jitis-meet.config` as
```nix
services.jitis-meet.config = {
lobby.enabled = true;
};
```

## Expected Behavior

Once the `lobby.enabled = true;` is put into the let's say the `configuration.nix` file, the lobby should be enable once one goes to the jitsi domain. 

## Notify maintainers

@cleeyv @ryantm @Lassulus @yayayayaka 

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc


```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.0, NixOS, 25.05 (Warbler), 25.05.20241119.23e89b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/c9wv7i0af6mysmy65x6nvyfw5izzxv4g-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357724
