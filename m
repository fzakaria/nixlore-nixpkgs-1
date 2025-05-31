From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xboxdrv: drop
Date: Sat, 31 May 2025 16:01:36 +0000
Message-ID: <368175.c2925370018@nixpkgs.nixlore.dev>
In-Reply-To: <368175@nixpkgs.nixlore.dev>
References: <368175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368175#issuecomment-2925370018
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, we aren't going to put in the effort to fix builds for discontinued/abandoned packages like this when they are relatively minor parts of larger packages that we believe more users will find useful. If xboxdrv becomes maintained again, or development effort is made to at least allow it to compile under NixOS's builder environment, there's certainly a case for re-introducing it. Hope that makes sense!
