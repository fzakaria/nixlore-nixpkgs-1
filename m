From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seagoat: init at 0.50.1
Date: Thu, 09 Jan 2025 08:03:23 +0000
Message-ID: <325545.rc1908314630@nixpkgs.nixlore.dev>
In-Reply-To: <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
References: <325545@nixpkgs.nixlore.dev> <325545.patch.5a2a28b60963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325545#discussion_r1908314630
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/seagoat/failing_tests.nix b/pkgs/by-name/se/seagoat/failing_tests.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "test_simple_regexp"
> +    "test_regexp_combined_with_chroma"
> +    "test_returns_file_list_1"
> +    "test_returns_file_list_2"
> +    "test_file_change_many_times_is_first_result"
> +    "test_newer_change_can_beat_frequent_change_in_past"
> +    "test_commit_messages_with_three_or_more_colons"
> +];

There shouldn't be a semi-colon here:

```suggestion
]
```

Also, please format this with [nixfmt-rfc-style](https://search.nixos.org/packages?channel=unstable&show=nixfmt-rfc-style&from=0&size=50&sort=relevance&type=packages&query=nixfmt-rfc-style) afterwards.
