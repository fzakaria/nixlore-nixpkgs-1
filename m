From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bk: init at 0.6.0
Date: Wed, 08 Nov 2023 20:02:19 +0000
Message-ID: <266324.c1802566534@nixpkgs.nixlore.dev>
In-Reply-To: <266324@nixpkgs.nixlore.dev>
References: <266324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266324#issuecomment-1802566534
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Force pushed an amend to remove `platforms = lib.platforms.linux;` as I don't see a reason, why this should not work on darwin as well..
