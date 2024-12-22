From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: replace pythonImportCheck(s) with pythonImportsCheck
Date: Sun, 22 Dec 2024 19:43:02 +0000
Message-ID: <367120.c2558573636@nixpkgs.nixlore.dev>
In-Reply-To: <367120@nixpkgs.nixlore.dev>
References: <367120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367120#issuecomment-2558573636
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 367120`

---
### `x86_64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- froide
- froide.dist
- python311Packages.froide
- python311Packages.froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 2 packages failed to build:

- python311Packages.meep
- python311Packages.pycangjie

  :white_check_mark: 43 packages built:

- ibus-engines.cangjie
- litestar
- litestar.dist
- python311Packages.django-cms
- python311Packages.django-cms.dist
- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist
- python311Packages.django-json-widget
- python311Packages.django-json-widget.dist
- python311Packages.djangocms-admin-style
- python311Packages.djangocms-admin-style.dist
- python311Packages.djangocms-alias
- python311Packages.djangocms-alias.dist
- python311Packages.djangocms-text-ckeditor
- python311Packages.djangocms-text-ckeditor.dist
- python311Packages.picologging
- python311Packages.picologging.dist
- python311Packages.python-poppler
- python311Packages.python-poppler.dist
- python311Packages.qtile-bonsai
- python311Packages.qtile-bonsai.dist
- python312Packages.django-cms
- python312Packages.django-cms.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-json-widget
- python312Packages.django-json-widget.dist
- python312Packages.djangocms-admin-style
- python312Packages.djangocms-admin-style.dist
- python312Packages.djangocms-alias
- python312Packages.djangocms-alias.dist
- python312Packages.djangocms-text-ckeditor
- python312Packages.djangocms-text-ckeditor.dist
- python312Packages.meep
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.pycangjie
- python312Packages.python-poppler
- python312Packages.python-poppler.dist
- python312Packages.qtile-bonsai
- python312Packages.qtile-bonsai.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist

---
### `aarch64-linux`

  :fast_forward: 8 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- froide
- froide.dist
- python311Packages.froide
- python311Packages.froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 2 packages failed to build:

- python311Packages.meep
- python311Packages.pycangjie

  :white_check_mark: 43 packages built:

- ibus-engines.cangjie
- litestar
- litestar.dist
- python311Packages.django-cms
- python311Packages.django-cms.dist
- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist
- python311Packages.django-json-widget
- python311Packages.django-json-widget.dist
- python311Packages.djangocms-admin-style
- python311Packages.djangocms-admin-style.dist
- python311Packages.djangocms-alias
- python311Packages.djangocms-alias.dist
- python311Packages.djangocms-text-ckeditor
- python311Packages.djangocms-text-ckeditor.dist
- python311Packages.picologging
- python311Packages.picologging.dist
- python311Packages.python-poppler
- python311Packages.python-poppler.dist
- python311Packages.qtile-bonsai
- python311Packages.qtile-bonsai.dist
- python312Packages.django-cms
- python312Packages.django-cms.dist
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.django-json-widget
- python312Packages.django-json-widget.dist
- python312Packages.djangocms-admin-style
- python312Packages.djangocms-admin-style.dist
- python312Packages.djangocms-alias
- python312Packages.djangocms-alias.dist
- python312Packages.djangocms-text-ckeditor
- python312Packages.djangocms-text-ckeditor.dist
- python312Packages.meep
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.pycangjie
- python312Packages.python-poppler
- python312Packages.python-poppler.dist
- python312Packages.qtile-bonsai
- python312Packages.qtile-bonsai.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist

---
### `x86_64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- froide
- froide.dist
- python311Packages.froide
- python311Packages.froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 13 packages failed to build:

- litestar
- litestar.dist
- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist
- python311Packages.picologging
- python311Packages.picologging.dist
- python311Packages.pycangjie
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist

  :white_check_mark: 25 packages built:

- python311Packages.django-cms
- python311Packages.django-cms.dist
- python311Packages.django-json-widget
- python311Packages.django-json-widget.dist
- python311Packages.djangocms-admin-style
- python311Packages.djangocms-admin-style.dist
- python311Packages.djangocms-alias
- python311Packages.djangocms-alias.dist
- python311Packages.djangocms-text-ckeditor
- python311Packages.djangocms-text-ckeditor.dist
- python311Packages.python-poppler
- python311Packages.python-poppler.dist
- python312Packages.django-cms
- python312Packages.django-cms.dist
- python312Packages.django-json-widget
- python312Packages.django-json-widget.dist
- python312Packages.djangocms-admin-style
- python312Packages.djangocms-admin-style.dist
- python312Packages.djangocms-alias
- python312Packages.djangocms-alias.dist
- python312Packages.djangocms-text-ckeditor
- python312Packages.djangocms-text-ckeditor.dist
- python312Packages.pycangjie
- python312Packages.python-poppler
- python312Packages.python-poppler.dist

---
### `aarch64-darwin`

  :fast_forward: 8 packages marked as broken and skipped:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- froide
- froide.dist
- python311Packages.froide
- python311Packages.froide.dist
- python312Packages.froide
- python312Packages.froide.dist

  :x: 13 packages failed to build:

- litestar
- litestar.dist
- python311Packages.django-filingcabinet
- python311Packages.django-filingcabinet.dist
- python311Packages.picologging
- python311Packages.picologging.dist
- python311Packages.pycangjie
- python312Packages.django-filingcabinet
- python312Packages.django-filingcabinet.dist
- python312Packages.picologging
- python312Packages.picologging.dist
- python312Packages.weaviate-client
- python312Packages.weaviate-client.dist

  :white_check_mark: 25 packages built:

- python311Packages.django-cms
- python311Packages.django-cms.dist
- python311Packages.django-json-widget
- python311Packages.django-json-widget.dist
- python311Packages.djangocms-admin-style
- python311Packages.djangocms-admin-style.dist
- python311Packages.djangocms-alias
- python311Packages.djangocms-alias.dist
- python311Packages.djangocms-text-ckeditor
- python311Packages.djangocms-text-ckeditor.dist
- python311Packages.python-poppler
- python311Packages.python-poppler.dist
- python312Packages.django-cms
- python312Packages.django-cms.dist
- python312Packages.django-json-widget
- python312Packages.django-json-widget.dist
- python312Packages.djangocms-admin-style
- python312Packages.djangocms-admin-style.dist
- python312Packages.djangocms-alias
- python312Packages.djangocms-alias.dist
- python312Packages.djangocms-text-ckeditor
- python312Packages.djangocms-text-ckeditor.dist
- python312Packages.pycangjie
- python312Packages.python-poppler
- python312Packages.python-poppler.dist
