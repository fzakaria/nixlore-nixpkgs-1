From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stalwart-cli: init at 0.10.7
Date: Fri, 24 Jan 2025 13:29:09 +0000
Message-ID: <373754.c2612534051@nixpkgs.nixlore.dev>
In-Reply-To: <373754@nixpkgs.nixlore.dev>
References: <373754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373754#issuecomment-2612534051
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR looks good, ive used a similar approach somewhere else and here was the problem.
When stalwart updates, and the hashes are not updated then this will break.
I dont think its a showstopper we just have to be cognizant of the fact that this needs to be updated as well everytime stalwart is updated until the update script in stalwart takes care of this package as well.
