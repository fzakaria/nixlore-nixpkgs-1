From: "ajaxbits" <ajaxbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] paperless-ngx: 2.0.1 -> 2.1.1
Date: Thu, 07 Dec 2023 23:21:07 +0000
Message-ID: <272563.c1846255512@nixpkgs.nixlore.dev>
In-Reply-To: <272563@nixpkgs.nixlore.dev>
References: <272563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272563#issuecomment-1846255512
X-GitHub-Login: ajaxbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think this is ready for review as it builds nicely on x86_64 linux and tests all pass. There are still compilation errors on aarch64-darwin, but I don't know if I can track down the error in a timely manner. Details [here](https://github.com/NixOS/nixpkgs/pull/272563#discussion_r1419750168). 

Let me know if the above issues should block this PR. But in the meantime, I'm marking this ready for review.
