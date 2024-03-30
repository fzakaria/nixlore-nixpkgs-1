From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add meta.repository field
Date: Sat, 30 Mar 2024 14:26:27 +0000
Message-ID: <294347.c2028087338@nixpkgs.nixlore.dev>
In-Reply-To: <294347@nixpkgs.nixlore.dev>
References: <294347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294347#issuecomment-2028087338
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The implementation in this PR suffers from some performance issues. Addressed in #300177.
> 
> To future nixpkgs mergers: `check-meta.nix` is one of the hottest nixpkgs paths and any performance hit here is noticeable. Please check the ofborg performance report before merging.

looked at the performance and it was less than 0.2 % increase in cpu time. however, other eval runs reported different increases with the same change which seems that the perf result for the change is lost in the noise. additionally, it doesn't appear that #300177 has any effect when compared to no-op changes like r-ryantm updates.
