From: "dbreyfogle" <dbreyfogle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbt-fusion: init at 2.0.0-beta.33
Date: Sat, 24 Jan 2026 22:16:41 +0000
Message-ID: <417372.c3795632569@nixpkgs.nixlore.dev>
In-Reply-To: <417372@nixpkgs.nixlore.dev>
References: <417372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417372#issuecomment-3795632569
X-GitHub-Login: dbreyfogle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @cameronraysmith, so I ended up closing for a few reasons:

- I'm not really using dbt fusion anymore and don't think I'd be able to keep up with and test new updates
- I think it might actually make more sense to package the dbt LSP separately
- Wasn't sure at the time if `autoPatchelfHook` was breaking the terms of the ELv2 license, but after reviewing the terms again I think this might be ok?

Feel free to reopen if you have ideas for the above points - in any case, glad it has been helpful.
