From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plotly: disable checks on darwin, unbreak
Date: Wed, 09 Oct 2024 19:31:30 +0000
Message-ID: <347567.c2403280913@nixpkgs.nixlore.dev>
In-Reply-To: <347567@nixpkgs.nixlore.dev>
References: <347567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347567#issuecomment-2403280913
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During a nixpkgs-review on x86-64-Linux when building for python 3.11 Edit: also breaks in the CI, same error):

```sh
       > FAILED plotly/tests/test_optional/test_px/test_px_input.py::test_build_df_from_vaex_and_polars[vaex] - ModuleNotFoundError: No module named 'vaex'
       > FAILED plotly/tests/test_optional/test_px/test_px_input.py::test_build_df_from_vaex_and_polars[polars] - ModuleNotFoundError: No module named 'polars'
       > FAILED plotly/tests/test_optional/test_px/test_px_input.py::test_build_df_with_hover_data_from_vaex_and_polars[hover_data0-vaex] - ModuleNotFoundError: No module named 'vaex'
       > FAILED plotly/tests/test_optional/test_px/test_px_input.py::test_build_df_with_hover_data_from_vaex_and_polars[hover_data0-polars] - ModuleNotFoundError: No module named 'polars'
       > FAILED plotly/tests/test_optional/test_px/test_px_input.py::test_build_df_with_hover_data_from_vaex_and_polars[hover_data1-vaex] - ModuleNotFoundError: No module named 'vaex'
       > FAILED plotly/tests/test_optional/test_px/test_px_input.py::test_build_df_with_hover_data_from_vaex_and_polars[hover_data1-polars] - ModuleNotFoundError: No module named 'polars'
```
