From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] stalwart_1: load default web interface and spam filter rules from store
Date: Thu, 19 Nov 2026 20:02:12 +0000
Message-ID: <590402.c7020697564@nixpkgs.nixlore.dev>
In-Reply-To: <590402@nixpkgs.nixlore.dev>
References: <590402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590402#issuecomment-7020697564
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261119200212.NKrLZzqQ6xW7D_d3jaVEjyASVNjuHRBj0LSmPXfQTMU@z>

I am wondering though, what happens to existing installations when we default this to true?

stalwart likes to save stuff like paths in its database, so i think this will only work for new installs not sure if we can do anything about it though

this could also mean that future updates (path changes) will not take any effect, we may need to use a stable path and update the link
