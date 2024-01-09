From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulip: build package from source
Date: Tue, 09 Jan 2024 07:56:13 +0000
Message-ID: <279545.c1882567364@nixpkgs.nixlore.dev>
In-Reply-To: <279545@nixpkgs.nixlore.dev>
References: <279545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279545#issuecomment-1882567364
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve updated the app for Electron 28. Let’s merge that first so we can use the version of Electron the app expects:

- #279756
