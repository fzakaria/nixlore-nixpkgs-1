From: "a-camarillo" <a-camarillo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] broom: init at 0.3.0
Date: Thu, 02 May 2024 14:30:24 +0000
Message-ID: <306057.c2090638580@nixpkgs.nixlore.dev>
In-Reply-To: <306057@nixpkgs.nixlore.dev>
References: <306057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306057#issuecomment-2090638580
X-GitHub-Login: a-camarillo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbraud I don't mind adding the updateScript, would I just add `passthru.updateScript = nix-update-script { };`. 

Also not entirely sure about the approach for making this change. Would I just create a new branch with a commit for adding the updateScript?
