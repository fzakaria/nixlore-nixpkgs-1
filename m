From: "Ciflire" <Ciflire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia vaapi drivers accessing wrong device
Date: Sat, 20 Jul 2024 10:53:55 +0000
Message-ID: <324553.c2241085693@nixpkgs.nixlore.dev>
In-Reply-To: <324553@nixpkgs.nixlore.dev>
References: <324553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/324553#issuecomment-2241085693
X-GitHub-Login: Ciflire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the real issue is the browser that cannot use webgpu in a `sync` setup, which iirc is supposed to be automatic
