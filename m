From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.publicsuffixlist: 1.0.2.20250606 -> 1.0.2.20250608
Date: Mon, 09 Jun 2025 16:08:53 +0000
Message-ID: <415226.c2956245066@nixpkgs.nixlore.dev>
In-Reply-To: <415226@nixpkgs.nixlore.dev>
References: <415226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415226#issuecomment-2956245066
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 415226`
Commit: `10e64889dbc24b9ed7781f817db9b6791d82d4bd`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- pretalx
- pretalx.dist
- pretalx.static

  :white_check_mark: 12 packages built:

- parsedmarc
- parsedmarc.dist
- python312Packages.checkdmarc
- python312Packages.checkdmarc.dist
- python312Packages.publicsuffixlist
- python312Packages.publicsuffixlist.dist
- python313Packages.checkdmarc
- python313Packages.checkdmarc.dist
- python313Packages.publicsuffixlist
- python313Packages.publicsuffixlist.dist
- trustymail
- trustymail.dist

---

Error logs: `x86_64-linux`

pretalx
<pre>  /nix/store/r01xrb3ls6jjsfh4ryv5v4k56b3p4dg7-python3.12-django-5.1.10/lib/python3.12/site-packages/django/core/cache/backends/base.py:118: CacheKeyWarning: Cache key contains characters that will cause errors if used with memcached: ':1:views.decorators.cache.cache_page.🍪 Version.GET.6ac71f022f3f7e01fd4bf626c189a01c.d41d8cd98f00b204e9800998ecf8427e.de.UTC_etag'
    warnings.warn(warning, CacheKeyWarning)

tests/agenda/test_agenda_schedule_export.py::test_html_export_language
  /nix/store/r01xrb3ls6jjsfh4ryv5v4k56b3p4dg7-python3.12-django-5.1.10/lib/python3.12/site-packages/django/core/cache/backends/base.py:118: CacheKeyWarning: Cache key contains characters that will cause errors if used with memcached: ':1:views.decorators.cache.cache_header.🍪 Version.d5329e19f58627a14d00007515b72dd6.de.UTC'
    warnings.warn(warning, CacheKeyWarning)

tests/agenda/test_agenda_schedule_export.py::test_html_export_language
  /nix/store/r01xrb3ls6jjsfh4ryv5v4k56b3p4dg7-python3.12-django-5.1.10/lib/python3.12/site-packages/django/core/cache/backends/base.py:118: CacheKeyWarning: Cache key contains characters that will cause errors if used with memcached: ':1:views.decorators.cache.cache_page.🍪 Version.GET.d5329e19f58627a14d00007515b72dd6.d41d8cd98f00b204e9800998ecf8427e.de.UTC'
    warnings.warn(warning, CacheKeyWarning)

tests/agenda/test_agenda_schedule_export.py::test_html_export_language
  /nix/store/r01xrb3ls6jjsfh4ryv5v4k56b3p4dg7-python3.12-django-5.1.10/lib/python3.12/site-packages/django/core/cache/backends/base.py:118: CacheKeyWarning: Cache key contains characters that will cause errors if used with memcached: ':1:views.decorators.cache.cache_page.🍪 Version.GET.d5329e19f58627a14d00007515b72dd6.d41d8cd98f00b204e9800998ecf8427e.de.UTC_etag'
    warnings.warn(warning, CacheKeyWarning)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/schedule/test_schedule_forms.py::test_clean_availabilities_fail[{"availabilities": [1]}-format] - assert 'format' in "['Die Verfügbarkeit wurde im falschen Format eingereich...
FAILED tests/submission/test_submission_type_model.py::test_submission_type_string[1440-24 hours] - AssertionError: assert 'Test (24 Stunden)' == 'Test (24 hours)'
=========== 2 failed, 1595 passed, 8 skipped, 198 warnings in 27.36s ===========</pre>
