From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [staging-next] gst_all_1.*,python3Packages.gst-python: follow-up for 1.22.9 -> 1.24.2 bump
Date: Tue, 23 Apr 2024 09:15:13 +0000
Message-ID: <306016.r2016700918@nixpkgs.nixlore.dev>
In-Reply-To: <306016@nixpkgs.nixlore.dev>
References: <306016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306016#pullrequestreview-2016700918
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This PR breaks the `hotdoc` build for me.  Same error on x86_64-linux and aarch64-darwin:
```
hotdoc-0.16/lib/python3.11/site-packages/hotdoc/core/tests/test_page.py::TestPage::test_meta_schema - AssertionError: InvalidPageMetadata not raised
```
