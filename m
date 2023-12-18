From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: Test for broken URLs in `manpage-urls.json`
Date: Mon, 18 Dec 2023 20:35:06 +0000
Message-ID: <273773.rc1430620272@nixpkgs.nixlore.dev>
In-Reply-To: <273773.rc1430542133@nixpkgs.nixlore.dev>
References: <273773@nixpkgs.nixlore.dev> <273773.rc1430542133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273773#discussion_r1430620272
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/tests/manpage-urls.py b/doc/tests/manpage-urls.py
> @@ -0,0 +1,109 @@
> [...]
> +    logger.info(f"Done: {broken} broken links, "
> +                f"{ok} correct links, and {unknown} unexpected status")
> +
> +    return count
> +
> +
> +def parse_args(args=None):
> +    parser = ArgumentParser(

```
❯ ruff check --extend-select ANN --ignore E401 doc/tests/manpage-urls.py
```

(`ANN` are the rules enforcing there are type annotations)
