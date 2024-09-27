From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pyopenweathermap: 0.1.1 -> 0.2.0
Date: Fri, 27 Sep 2024 14:11:57 +0000
Message-ID: <344889.c2379380732@nixpkgs.nixlore.dev>
In-Reply-To: <344889@nixpkgs.nixlore.dev>
References: <344889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344889#issuecomment-2379380732
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks `home-assistant-component-tests.openweathermap`!

```
FAILED tests/components/openweathermap/test_config_flow.py::test_successful_config_flow - TypeError: WeatherReport.__init__() missing 1 required positional argument:...
FAILED tests/components/openweathermap/test_config_flow.py::test_abort_config_flow - TypeError: WeatherReport.__init__() missing 1 required positional argument:...
FAILED tests/components/openweathermap/test_config_flow.py::test_config_flow_options_change - TypeError: WeatherReport.__init__() missing 1 required positional argument:...
FAILED tests/components/openweathermap/test_config_flow.py::test_form_invalid_api_key - TypeError: WeatherReport.__init__() missing 1 required positional argument:...
FAILED tests/components/openweathermap/test_config_flow.py::test_form_api_call_error - TypeError: WeatherReport.__init__() missing 1 required positional argument:...
```
