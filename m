From: "sg-qwt" <sg-qwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspell: fix wrap aspell with data-dirs
Date: Fri, 30 Jan 2026 16:42:30 +0000
Message-ID: <411500.c3824660312@nixpkgs.nixlore.dev>
In-Reply-To: <411500@nixpkgs.nixlore.dev>
References: <411500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411500#issuecomment-3824660312
X-GitHub-Login: sg-qwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa Would you mind revert this PR, this breaks aspellWithDicts, which affects many users.
