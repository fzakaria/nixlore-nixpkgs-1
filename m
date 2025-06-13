From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proj: 9.6.1 -> 9.6.2
Date: Fri, 13 Jun 2025 09:44:32 +0000
Message-ID: <416377.c2969765869@nixpkgs.nixlore.dev>
In-Reply-To: <416377@nixpkgs.nixlore.dev>
References: <416377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416377#issuecomment-2969765869
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pyproj tests are failing

```
FAILED test/test_transformer.py::test_transform_bounds__antimeridian - AssertionError:
FAILED test/test_transformer.py::test_transform_bounds__antimeridian__xy - AssertionError:
FAILED test/test_transformer.py::test_transform_bounds__ignore_inf[ESRI:102036-input_bounds0-expected_bounds0] - AssertionError:
FAILED test/test_transformer.py::test_transform_bounds__ignore_inf[ESRI:54026-input_bounds1-expected_bounds1] - AssertionError:
```
