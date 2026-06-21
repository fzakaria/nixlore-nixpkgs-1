From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: security.acme doesn't work nicely with acme-dns provider
Date: Sun, 21 Jun 2026 21:15:25 +0000
Message-ID: <344684.c4763312328@nixpkgs.nixlore.dev>
In-Reply-To: <344684@nixpkgs.nixlore.dev>
References: <344684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344684#issuecomment-4763312328
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After running into this again, looking in the issue tracker and finding my own 2 year old issue, I decided to finally tackle this 😆 

Fix in https://github.com/NixOS/nixpkgs/pull/534035, with an explanation on why I went that path now.
