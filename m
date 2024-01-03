From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: change etags for statically compressed files served from store
Date: Wed, 03 Jan 2024 05:09:59 +0000
Message-ID: <278380.c1874855138@nixpkgs.nixlore.dev>
In-Reply-To: <278380@nixpkgs.nixlore.dev>
References: <278380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278380#issuecomment-1874855138
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Theoretically this change can be adopted in the upstream nginx?
I recently tried to find out from them whether an existing patch would be suitable for adding to the upstream, but they said that the patch was not suitable.
Maybe somehow it will be possible to come to an agreement with them and solve this problem immediately upstream.
And would it be suitable to generate an etag based on the file path + file size + file modification time?
