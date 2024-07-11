From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: 8.0.6 -> 8.0.7
Date: Thu, 11 Jul 2024 18:26:34 +0000
Message-ID: <326100.c2223616035@nixpkgs.nixlore.dev>
In-Reply-To: <326100@nixpkgs.nixlore.dev>
References: <326100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326100#issuecomment-2223616035
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In @326130 I'm not getting nearly so many failures (I've fixed godot3-mono since my last nixpkgs-review).

I was left with:

- beatsabermodmanager
- garnet

With both seems to have issues with dependencies on the wrong runtime package versions.  I haven't had a chance to fix either of them yet.
