From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] postgresqlPackages.tsja: init at 0.5.0
Date: Wed, 25 Oct 2023 23:43:43 +0000
Message-ID: <262224.c1780204785@nixpkgs.nixlore.dev>
In-Reply-To: <262224@nixpkgs.nixlore.dev>
References: <262224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262224#issuecomment-1780204785
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you look into the darwin build failure? Likely it is missing a header, or you could mark it as broken, or not as a supported platform
