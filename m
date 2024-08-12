From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire-pulse gets killed whenever something tries to use it
Date: Mon, 12 Aug 2024 13:52:15 +0000
Message-ID: <334140.c2284052732@nixpkgs.nixlore.dev>
In-Reply-To: <334140@nixpkgs.nixlore.dev>
References: <334140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/334140#issuecomment-2284052732
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running it along with `killsnoop` from `bcc`, that should tell you what is killing every process.
