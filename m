From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Wed, 06 Aug 2025 20:37:28 +0000
Message-ID: <380691.c3161534148@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#issuecomment-3161534148
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See `homepage` missing from a lot of the plugins in `generated.json` and some have a weird page listed. How is that being fetched? Don't we have that from the master list or is this supposed to be more helpful `meta` information scrubbed from somewhere? 

(Sorry, still haven't reviewed the python, yet... just cursory stuff since it's end of my work day and my eyes are getting tired.)

```json
  "NotebookNavigator-nvim": {
    "description": "A neovim plugin to navigate and execute code cells",
    "homepage": null,
    "info": {
      "alias": null,
      "branch": null,
      "repo": {
        "name": "NotebookNavigator.nvim",
        "owner": "GCBallesteros"
      }
    },
    "license": null,
    "nurl_result": {
      "args": {
        "hash": "sha256-+FLHJ1tfIplXhO/6kajdcDBTIsNYN9kCOR9IdhXL6d4=",
        "owner": "GCBallesteros",
        "repo": "NotebookNavigator.nvim",
        "rev": "20cb6f72939194e32eb3060578b445e5f2e7ae8b"
      },
      "fetcher": "fetchFromGitHub"
    },
    "version": "0-unstable-2024-05-23"
  },
```

```json
  "NrrwRgn": {
    "description": "A Narrow Region Plugin for vim (like Emacs Narrow Region)",
    "homepage": "http://www.vim.org/scripts/script.php?script_id=3075",
    "info": {
      "alias": null,
      "branch": null,
      "repo": {
        "name": "NrrwRgn",
        "owner": "chrisbra"
      }
    },
    "license": null,
    "nurl_result": {
      "args": {
        "hash": "sha256-ULlstztsQxzDicj1OWexNWwwhcomaUJ4MagK5hb2nFU=",
        "owner": "chrisbra",
        "repo": "NrrwRgn",
        "rev": "e027db9d94f94947153cd7b5ac9abd04371ab2b0"
      },
      "fetcher": "fetchFromGitHub"
    },
    "version": "0-unstable-2022-02-13"
  },
```
