From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OCaml: default to version 5.3
Date: Thu, 10 Apr 2025 11:24:09 +0000
Message-ID: <397478.c2792422884@nixpkgs.nixlore.dev>
In-Reply-To: <397478@nixpkgs.nixlore.dev>
References: <397478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397478#issuecomment-2792422884
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please apply nixfmt-rfc-style in its current version. The entire tree has been formatted and we should consider a failing check to be actionable here. An issue in its output is not justification for ignoring the check, and you’d be leaving this problem for the next user or the next treewide format.

I understand you may not like how this is being formatted, it may even be a bug upstream, but in the end these are mostly nits that the standardization is intended to remove.
