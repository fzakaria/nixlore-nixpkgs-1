From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: esphome
Date: Wed, 18 Dec 2024 17:06:16 +0000
Message-ID: <365717.c2551853181@nixpkgs.nixlore.dev>
In-Reply-To: <365717@nixpkgs.nixlore.dev>
References: <365717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365717#issuecomment-2551853181
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And master tests also fine with 2024.11.3

```
esphome> Executing pytestCheckPhase
esphome> ============================= test session starts ==============================
esphome> platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
esphome> rootdir: /build/source
esphome> configfile: pyproject.toml
esphome> testpaths: tests
esphome> plugins: hypothesis-6.112.2, asyncio-0.23.8, cov-nixpkgs-stub-1.0.0, mock-3.14.0
esphome> asyncio: mode=Mode.STRICT
esphome> collected 481 items                                                            
esphome> 
esphome> tests/component_tests/binary_sensor/test_binary_sensor.py ...            [  0%]
esphome> tests/component_tests/button/test_button.py ...                          [  1%]
esphome> tests/component_tests/deep_sleep/test_deep_sleep.py ....                 [  2%]
esphome> tests/component_tests/packages/test_packages.py ..............           [  4%]
esphome> tests/component_tests/sensor/test_sensor.py .                            [  5%]
esphome> tests/component_tests/text/test_text.py .....                            [  6%]
esphome> tests/component_tests/text_sensor/test_text_sensor.py ....               [  7%]
esphome> tests/dashboard/test_web_server.py ..                                    [  7%]
esphome> tests/dashboard/util/test_file.py ....                                   [  8%]
esphome> tests/unit_tests/test_codegen.py ....................................... [ 16%]
esphome> ......................                                                   [ 20%]
esphome> tests/unit_tests/test_config_validation.py ............................. [ 27%]
esphome> .........................                                                [ 32%]
esphome> tests/unit_tests/test_core.py .......................................... [ 40%]
esphome> ........................................................................ [ 55%]
esphome> .............................................................            [ 68%]
esphome> tests/unit_tests/test_cpp_generator.py ................................. [ 75%]
esphome> ............................                                             [ 81%]
esphome> tests/unit_tests/test_cpp_helpers.py ....                                [ 82%]
esphome> tests/unit_tests/test_helpers.py ....................................... [ 90%]
esphome> .....................                                                    [ 94%]
esphome> tests/unit_tests/test_wizard.py ......................                   [ 99%]
esphome> tests/unit_tests/test_yaml_util.py ....                                  [100%]
esphome> 
esphome> ============================= 481 passed in 7.56s ==============================
esphome> Finished executing pytestCheckPhase
esphome> Running phase: pytestcachePhase
esphome> Running phase: pytestRemoveBytecodePhase
