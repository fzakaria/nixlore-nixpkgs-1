From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minio configuration is only possible via a hack
Date: Fri, 16 Aug 2024 05:36:35 +0000
Message-ID: <335025.c2292843640@nixpkgs.nixlore.dev>
In-Reply-To: <335025@nixpkgs.nixlore.dev>
References: <335025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/335025#issuecomment-2292843640
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the right way would be to add a `settings` option that allows to set these variables. I would keep credentials and settints separated. This makes it easier to use with tools like agenix.
