From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 05 Jul 2025 10:56:56 +0000
Message-ID: <411958.r2989829927@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#pullrequestreview-2989829927
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some VM tests work, others have failed dependencies (because the extensions don't support v18, yet). The main postgresql VM tests don't work, yet, because they depend on plv8.

(not a blocker, this will sort out itself over time)

---

Since the warning in the NixOS module will be kept for longer than just this beta, let's fix that before merge, though.
