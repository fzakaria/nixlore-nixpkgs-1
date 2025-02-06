From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/version: validate system.stateVersion
Date: Thu, 06 Feb 2025 02:15:44 +0000
Message-ID: <351158.c2638611109@nixpkgs.nixlore.dev>
In-Reply-To: <351158@nixpkgs.nixlore.dev>
References: <351158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351158#issuecomment-2638611109
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even a simpler patch that only uses a regex to validate instead of a set of valid versions would be a big help. I just got finished diagnosing an issue with a noob's config that was caused by `system.stateVersion = "unstable";`, and having the type system catch that with a regex would have saved us all some time.
