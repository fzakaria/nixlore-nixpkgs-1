From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-render-docs: init redirects system
Date: Fri, 08 Nov 2024 21:24:14 +0000
Message-ID: <353513.rc1835070844@nixpkgs.nixlore.dev>
In-Reply-To: <353513@nixpkgs.nixlore.dev>
References: <353513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353513#discussion_r1835070844
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/nixos-render-docs/README.md b/pkgs/tools/nix/nixos-render-docs/README.md
> @@ -0,0 +1,82 @@
> [...]
> +
> +NixOS Render Docs is a renderer originally made for documentation written in the [DocBook](https://docbook.org/whatis) format, which was then dropped in support for CommonMark, a flavour of markdown, following [this RFC](https://github.com/NixOS/rfcs/pull/72). This shift aligns the project with more accessible documentation formats and community standards (along with the recent shift to [Diátaxis](https://diataxis.fr/)), enabling easier contributions and enhancing readability for new users.
> +
> +Having our own renderer gives us a few key benefits:
> +- **Control and Flexibility**: We own the code, we can manipulate and extend it however we like. An example of this is the integration of option docs and our solution to redirecting away from broken links, as described in detail below.
> +- **Scalability and Extensibility**: As the NixOS documentation grows, having a renderer under our control makes it easier to scale and introduce new features without being limited by the constraints of external tools. Future enhancements, such as tested code blocks or localized versions of documentation, can be seamlessly integrated.
> +
> +Several alternatives were considered, a detailed analysis on the trade-offs with each alternative can be found here: https://ethercalc.net/dc4vcnnl8zv0

```suggestion
Several alternatives to `nixos-render-docs` were discussed in the past.
A detailed analysis can be found in a [table comparing documentation rendering framework](https://ethercalc.net/dc4vcnnl8zv0).
```
