From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docopts: Expose docopts.sh as well as docopts itself
Date: Tue, 02 Dec 2025 11:41:33 +0000
Message-ID: <408168.c3601616723@nixpkgs.nixlore.dev>
In-Reply-To: <408168@nixpkgs.nixlore.dev>
References: <408168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408168#issuecomment-3601616723
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lgtm. Although it seems, that just adding another patch to the `patches = [ ...` array would be a cleaner solution since bash files are aware of their own source path and you could add to path relative to that.
