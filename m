From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: expose update.sh under generate-dotnet-sdk
Date: Fri, 09 May 2025 14:35:54 +0000
Message-ID: <405282.c2866790131@nixpkgs.nixlore.dev>
In-Reply-To: <405282@nixpkgs.nixlore.dev>
References: <405282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405282#issuecomment-2866790131
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Instead of exposing mkWrapper, couldn't we modify it so you can override the unwrapped package it uses using lib.makeOverridable or something similar?

This is cool with me.  That's what I was thinking about with "Another option might be to make the wrapper function overridable."

I'm just not sure exactly how it would work.
