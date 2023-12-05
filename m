From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fscan` panic while port scanning
Date: Tue, 05 Dec 2023 15:12:22 +0000
Message-ID: <272266.c1840990342@nixpkgs.nixlore.dev>
In-Reply-To: <272266@nixpkgs.nixlore.dev>
References: <272266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272266#issuecomment-1840990342
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your bug report, I have successfully reproduced the issue.

I did not review PR #267190 in time before it was merged, and the upstream fix did not use a new version number or force push to the tag.
