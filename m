From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] snx-rs: 2.2.3 -> 2.9.0
Date: Wed, 29 Jan 2025 07:00:55 +0000
Message-ID: <376344.rc1933353972@nixpkgs.nixlore.dev>
In-Reply-To: <376344.rc1931113398@nixpkgs.nixlore.dev>
References: <376344@nixpkgs.nixlore.dev> <376344.rc1931113398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376344#discussion_r1933353972
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

Thanks.

Just for future reference, the message of the commit should be `maintainers: Add shavyn`, not `maintainers: Add <Shayn>`, the angle brackets from the guide are there only as a placeholder with the name of the placeholder inside the angle brackets where one is expected to replace the whole `<name_of_the_placeholder>` with their text. This is often seen in Linux guides etc. E.g.:
```sh
# Run the following command with your user specified:
sh ./assign-user.sh -u <user> -t <timeout> -o <output>
```
where `<user>` can be, for example, `adam`, `<timeout>` can be `60`, and `<output>` can be `output_file.log`.
