From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.mDNSResponder: patch header to match SDK
Date: Sun, 12 Nov 2023 17:18:03 +0000
Message-ID: <267079.r1726295728@nixpkgs.nixlore.dev>
In-Reply-To: <267079@nixpkgs.nixlore.dev>
References: <267079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267079#pullrequestreview-1726295728
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

[mDNSMacOSX/mDNSResponder.xcodeproj/project.pbxproj](https://github.com/apple-oss-distributions/mDNSResponder/blob/92704310616e8df5f70b4a0993e266aba19cd1b9/mDNSMacOSX/mDNSResponder.xcodeproj/project.pbxproj#L1721) also does the substitution, so LGTM.

Reviewed-by: wegank <wegank@users.noreply.github.com>
