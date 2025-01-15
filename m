From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] readest: init at 0.9.7
Date: Wed, 15 Jan 2025 18:05:36 +0000
Message-ID: <372249.c2593614238@nixpkgs.nixlore.dev>
In-Reply-To: <372249@nixpkgs.nixlore.dev>
References: <372249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372249#issuecomment-2593614238
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run the binary I get this error:

> Failed to initialize gtk backend!: BoolError { message: "Failed to initialize GTK", filename: "/build/readest-0.9.5-vendor.tar.gz/gtk/src/rt.rs", function: "gtk::rt::init", line: 141 }

Does it work for you?
