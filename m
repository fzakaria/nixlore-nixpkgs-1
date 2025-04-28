From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefox-bin: enable for darwin
Date: Mon, 28 Apr 2025 02:34:22 +0000
Message-ID: <400246.c2833837444@nixpkgs.nixlore.dev>
In-Reply-To: <400246@nixpkgs.nixlore.dev>
References: <400246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400246#issuecomment-2833837444
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't have a x86_64-darwin machine but it builds for the platform and I assume since the bundle is universal, it should work fine.
> 
> I've noticed that Developer Edition complains about not being able to start with my profile that is managed by HM. The Beta bundle works fine. Also, I can manually select profile using Profile Manager with DevEdition, and then it also works. I don't know if this is maybe a general issue with DevEdition, not specific to binary build. Would need to explore separately.

The profile issue is something that pops up from time to time for me, as well. I haven't pinned it down. But, thought it was just related to the stuff we were dealing with in HM and profile versions on darwin.
