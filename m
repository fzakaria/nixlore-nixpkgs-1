From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rnote: unbreak darwin
Date: Wed, 19 Mar 2025 09:50:04 +0000
Message-ID: <356389.c2735969515@nixpkgs.nixlore.dev>
In-Reply-To: <356389@nixpkgs.nixlore.dev>
References: <356389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356389#issuecomment-2735969515
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this did fix the build, the application itself is not functional. Crashes on startup:

```
(rnote:96680): Gdk-ERROR **: 10:16:13.557: Resource path /com/github/flxzt/rnote/icons/scalable/actions/cursor-dot-medium.svg is not a valid image: Unrecognized image file format
```
