From: "appsforartists" <appsforartists@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handheld-daemon: 3.7.0 -> 3.8.1
Date: Thu, 19 Dec 2024 20:54:55 +0000
Message-ID: <366498.c2555757029@nixpkgs.nixlore.dev>
In-Reply-To: <366498@nixpkgs.nixlore.dev>
References: <366498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366498#issuecomment-2555757029
X-GitHub-Login: appsforartists
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any new binary calls, so this should work.  I think the `bootc` stuff is all optional.

It might be worth asking @antheas if there are any environment variables we should be setting.
