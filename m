From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: libapparmor
Date: Tue, 20 May 2025 11:28:38 +0000
Message-ID: <409032.c2893995890@nixpkgs.nixlore.dev>
In-Reply-To: <409032@nixpkgs.nixlore.dev>
References: <409032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/409032#issuecomment-2893995890
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, pycache is still there. SO its part of the build that generates pycache, and seemingly ignores `SOURCE_DATE_EPOCH`.
