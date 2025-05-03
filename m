From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmni: drop
Date: Sat, 03 May 2025 12:08:07 +0000
Message-ID: <403802.c2848595749@nixpkgs.nixlore.dev>
In-Reply-To: <403802@nixpkgs.nixlore.dev>
References: <403802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403802#issuecomment-2848595749
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> so it makes sense to call a client "done".

I would interpret "completed" as "no new features". So I would expect upstream to still make compatibility fixes, e.g. for newer gcc. Especially when they changed "not maintained" to "completed" recently.

Thus, I'm not sure whether the call to just drop based on "no maintenance" was correct here...
