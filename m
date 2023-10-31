From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: disable log upload by default
Date: Tue, 31 Oct 2023 14:15:22 +0000
Message-ID: <263717.c1787306515@nixpkgs.nixlore.dev>
In-Reply-To: <263717@nixpkgs.nixlore.dev>
References: <263717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263717#issuecomment-1787306515
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it should be disabled by default, but I think the option should be exposed. My reasoning is:
1) Currently people that have worked with TS support in the past will have a degraded experience next time they interact. And they might not know why the interaction is suddenly degraded.
2) It creates a gap between the nixpkgs' version of TS and other packaged versions. This will further cause unexpected issues when interacting with support.
