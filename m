From: "usertam" <usertam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libarchive: Remove dependency on e2fsprogs
Date: Sat, 28 Jun 2025 13:20:24 +0000
Message-ID: <420658.c3015251209@nixpkgs.nixlore.dev>
In-Reply-To: <420658@nixpkgs.nixlore.dev>
References: <420658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420658#issuecomment-3015251209
X-GitHub-Login: usertam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And IIRC libarchive should even build correctly without that patch; if it is the case I suggest we can just drop the patch here and skip waiting for upstream.
