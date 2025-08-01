From: "earthnuker" <earthnuker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tandoor-recipes: add 'database.createLocally'
Date: Fri, 01 Aug 2025 14:39:40 +0000
Message-ID: <403669.c3144816887@nixpkgs.nixlore.dev>
In-Reply-To: <403669@nixpkgs.nixlore.dev>
References: <403669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403669#issuecomment-3144816887
X-GitHub-Login: earthnuker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

i'm currently setting up tandoor-recipes on my homeserver and I'm also running paperless-ngx, and while reviewing this NixOS modules i noticed it [sets values in the paperless service config](https://github.com/NixOS/nixpkgs/pull/403669/files#diff-037e078bbade9d75ebd2c2483758086e501d0d4cc2464647c64a2ec4492c4fafR187-R192), which seems very... odd, is that intentional or a copy-paste mishap?

best regards,
Earthnuker
