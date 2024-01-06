From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: fix static check platform
Date: Sat, 06 Jan 2024 11:15:21 +0000
Message-ID: <279097.c1879640305@nixpkgs.nixlore.dev>
In-Reply-To: <279097@nixpkgs.nixlore.dev>
References: <279097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279097#issuecomment-1879640305
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before 1a5bd697adecf27385b69352485baa52a6e02fe9, we were disabling -pie on those targets. Now it's enabled, and things are broken. #279046 allows us to enable it without things breaking, but is an stdenv rebuild; this just disables it again.
