From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sportstracker: init at 8.0.1
Date: Sat, 30 Mar 2024 14:54:09 +0000
Message-ID: <300075.c2028095300@nixpkgs.nixlore.dev>
In-Reply-To: <300075@nixpkgs.nixlore.dev>
References: <300075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300075#issuecomment-2028095300
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `libjfxwebkit.so` isn't currently supported in the latest JDKs.
https://github.com/NixOS/nixpkgs/issues/162064

Not sure what I can do, but I'll try some things.

This PR might solve the problem: https://github.com/NixOS/nixpkgs/pull/222971 (though ATM it doesn't yet edit `jdk21`)
