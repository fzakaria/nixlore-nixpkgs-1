From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] livekit-ingress: init
Date: Sun, 25 May 2025 23:43:32 +0000
Message-ID: <409757.c2908163669@nixpkgs.nixlore.dev>
In-Reply-To: <409757@nixpkgs.nixlore.dev>
References: <409757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409757#issuecomment-2908163669
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> also because we might want to make the config more automagic?

The more automatic part means sharing a redis instance with the livekit module, if both are run on the same host.
