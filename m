From: "DataHearth" <DataHearth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] triptych.nvim: add plenary-nvim as required dependency
Date: Mon, 25 Nov 2024 11:30:56 +0000
Message-ID: <358924.c2497755776@nixpkgs.nixlore.dev>
In-Reply-To: <358924@nixpkgs.nixlore.dev>
References: <358924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358924#issuecomment-2497755776
X-GitHub-Login: DataHearth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM
> 
> BTW: #352277 output:
> 
> ```
> Require check succeeded for the following modules:
>   - triptych.autocmds
>   - triptych.config
>   - triptych.diagnostics
>   - triptych.git
>   - triptych.help
>   - triptych.highlight_groups
>   - triptych.icons
>   - triptych.logger
>   - triptych.state
>   - triptych.syntax_highlighting
>   - triptych.types
>   - triptych.utils
>   - test_framework.queue
>   - test_framework.test
>   - test_framework.utils
> All lua modules were checked.
> 
> Require check failed for the following modules:
>   - triptych
>   - triptych
>   - triptych.actions
>   - triptych.event_handlers
>   - triptych.float
>   - triptych.fs
>   - triptych.mappings
>   - triptych.view
> ```

I'm wondering why those modules are failing to require. They're not linked to optional dependencies like `nvim-lsp-files-operation` or `nvim-web-devicons`. Does this new check provides logs or reason(s) why they failed?
