From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s: package k3s-killall script
Date: Tue, 07 May 2024 05:43:36 +0000
Message-ID: <309099.r2042113976@nixpkgs.nixlore.dev>
In-Reply-To: <309099@nixpkgs.nixlore.dev>
References: <309099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309099#pullrequestreview-2042113976
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks for doing this!

One optional piece of feedback: I agree with @euank that the `sed` stuff looks fragile. I think it would be cleaner to just inline the script with the necessary changes for NixOS, for two reasons: 1) it's not very long, and 2) as previously mentioned, it makes some sweeping changes to the system so it might be better for maintainers to have the contents front and center so they can see what they're dealing with.

Reviewed-by: thomasjm <thomasjm@users.noreply.github.com>
