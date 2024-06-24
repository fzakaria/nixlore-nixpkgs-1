From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erlang_27: init 27.0; erlang_27-rc3: remove
Date: Mon, 24 Jun 2024 11:18:00 +0000
Message-ID: <313173.c2186332543@nixpkgs.nixlore.dev>
In-Reply-To: <313173@nixpkgs.nixlore.dev>
References: <313173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313173#issuecomment-2186332543
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Docs should be a different package output. Like:

> outputs = [ "dev" "lib" "man" "out" ];
