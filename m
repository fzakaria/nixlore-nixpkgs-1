From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] dotnet: february 2025 releases
Date: Mon, 17 Feb 2025 14:29:56 +0000
Message-ID: <381484.c2663294590@nixpkgs.nixlore.dev>
In-Reply-To: <381484@nixpkgs.nixlore.dev>
References: <381484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381484#issuecomment-2663294590
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I changed the approach here with feature bands > 1xx, so it actually uses the VMR runtime/packages where possible.  I also covered 8_0_3xx which wasn't done before.

I was originally planning on prioritising source provenance over feature band, but I see that it wouldn't be particularly user-friendly.
