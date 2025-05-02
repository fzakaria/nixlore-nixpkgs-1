From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.gpu-rir: init at 0-unstable-2025-01-20
Date: Fri, 02 May 2025 13:06:01 +0000
Message-ID: <403598.r2811965645@nixpkgs.nixlore.dev>
In-Reply-To: <403598@nixpkgs.nixlore.dev>
References: <403598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403598#pullrequestreview-2811965645
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Aside from the question about `meta.broken`, looks good. I'm not sure why (deprecated) `FindCUDA` fails to set `CMAKE_CUFFT_LIBRARIES`, I'd add investigating this as a TODO. Also I'd check whether upstream is aware they're using unsupported functionality

Reviewed-by: SomeoneSerge <SomeoneSerge@users.noreply.github.com>
