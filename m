From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja_1_11: init at 1.11.1
Date: Tue, 12 Nov 2024 14:13:50 +0000
Message-ID: <354367.c2470648035@nixpkgs.nixlore.dev>
In-Reply-To: <354367@nixpkgs.nixlore.dev>
References: <354367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354367#issuecomment-2470648035
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the issue here is that the version depends on the rev, unlike most of the nixpkgs where it does not.

And the tools were written in assumption to that.
